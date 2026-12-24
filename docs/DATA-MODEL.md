# Data Model

The database is owned by `backend` and evolved by Alembic migrations in
`backend/alembic`. The model separates source snapshots, catalog products,
manual presentation, pricing, dedup decisions and showcase configuration.

## Core catalog entities

| Table | Responsibility |
|-------|----------------|
| `products` | catalog product: designer, primary listing, gender, availability mode, lifecycle/visibility state, manual weight, weight rule, presentation overrides and `search_text` |
| `product_listings` | atomic source product: source, external id, URL/handle, source title/descriptions, raw brand/category, orderability, ingest mode |
| `product_listing_members` | many-to-many membership of listings in a catalog product |
| `product_listing_variants` | source variants: title, SKU, price, compare-at price, currency, orderability |
| `product_listing_images` | source image URLs per listing |
| `product_listing_gallery_images` | ordered display image stack per product/listing, source images can be hidden, uploaded assets can be removed |
| `product_price_overrides` | manual RUB price and optional old RUB price (discount effect) |
| `product_filter_assignments` | product-to-filter links and pending assignment state |
| `image_assets` | uploaded media assets (product images, showcase media, source logos) |

### Product states

- `products.title_override`, `brand_override_name`, `description_text`,
  `description_html`, `description_visibility` — manual presentation layer,
  stored directly on the product.
- `products.search_text` — generated search document (source listings plus
  presentation overrides) indexed by a `pg_trgm` GIN index and maintained by
  database triggers.
- `products.visibility_status`: `visible` / `hidden` — storefront visibility.
- `products.availability_mode`: `in_stock` / `by_order` — commercial mode
  (`В наличии` / `Под заказ`).
- `products.lifecycle_status`: `active` / `merged` — merged products remain as
  history after dedup.
- `product_listings.orderability_status`: `orderable` / `sold_out` /
  `unavailable` — availability at the source; independent from storefront
  visibility and commercial mode.
- `status_reason` explains unavailable listings (`missing_weight`,
  `missing_currency`, `missing_variants`, `source_removed`, etc.).

## Designers and sources

- `designers` — public designer/brand: name, slug, description, enabled flag,
  manual-disable state.
- `designer_source_names` — source brand names mapped to one public designer;
  multiple source brands can be merged under one designer.
- `sources` — source registry (key, title, base URL, adapter, enabled flags,
  description display mode, dedup flag, logo, ordering).
- `source_settings` — per-source ingest/display policy.
- `source_sync_state` — last sync status, timestamps and errors.
- `admin_brand_view` / `admin_designer_view` — NEW/AGAIN review state for
  brands and designers.
- `admin_product_view` / `admin_again_view` / `catalog_presence_state` —
  product review badges (NEW / AGAIN) and presence tracking.

## Taxonomy and showcase

- `filters`, `filter_nodes` — filter tree: filters and multifilters, keywords,
  gender scope, enabled state.
- `filter_local_category_keywords`, `filter_title_keywords` — automatic
  assignment rules.
- `filter_manual_products` — manual product membership in filters.
- `custom_catalogs`, `custom_catalog_products` — custom catalogs/favorites.
- `showcase_categories`, `showcase_category_attachments`,
  `showcase_category_attachment_hidden_nodes` — storefront category structure
  and hidden nodes.
- `showcase_settings`, `showcase_carousel_images` — storefront settings and
  carousel media.
- `site_about_settings`, `site_about_photos`, `site_question_items`,
  `site_notification_settings`, `site_access_settings` — editable site content
  and password gate.

## Pricing, weight and suppliers

- `pricing_settings` — singleton pricing formula settings: rates, thresholds,
  duties, fees, taxes, markup, rounding mode, service surcharge rules.
- `suppliers`, `supplier_shipping_rates` — supplier shipping rate table by
  weight range.
- `weight_rules`, `weight_rule_keywords`, `weight_recalc_runtime_state` —
  automatic weight lookup by product title keywords and recalculation state.
- `bybit` rate values are cached in `pricing_settings` and refreshed by
  `backend-worker` (or on-demand when auto rate is enabled).

## Deduplication

- `product_dedup_candidates` — candidate pairs with score and reasons.
- `product_dedup_decisions` — merge/reject decisions and target product.
- `product_dedup_decision_members` — input products of a decision.

Dedup scoring uses designer/title similarity, price closeness, handle and SKU
signals; merge creates a flat union of member listings on the target product
and marks input products as `merged`.

## Sync and auth

- `sync_jobs`, `sync_job_source_runs`, `sync_applied_batches` — sync job
  orchestration, per-source results and idempotent event application.
- `admin_role`, `admin_user` — roles, permissions and active state.
- `admin_ui_settings` — admin UI/runtime settings, including auto-sync state.
- `admin_payment` — payment/order links created through Antilopay.

## Write rules

- Sync writes only the source layer (`product_listings`, variants, source
  images) and derived catalog links; it never overwrites manual presentation,
  manual price overrides or display image order. Variants and gallery rows are
  updated in place when the order is unchanged, avoiding delete/reinsert churn.
- Manual edits update catalog product fields, presentation, overrides, display
  images and filter links through backend services.
- Source images are hidden, not deleted; uploaded images can be removed from
  the display stack.
- Product delete/merge updates visibility/lifecycle state and related links
  inside backend transactions.
