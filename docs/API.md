# API

All HTTP routes are served by `backend` under `/api/v1`. Browser clients use
same-origin requests through their nginx container, which proxies `/api/` to
`backend:8000`.

## Conventions

- JSON request/response bodies use `snake_case`.
- Admin routes require an authenticated session and a permission scope; see
  [AUTH.md](./AUTH.md).
- Storefront routes under `/site/*` are public, except catalog/content routes
  guarded by the optional site password gate (`require_site_access`).
- Public OpenAPI schema: `GET /api/openapi/public.json`;
  Swagger UI: `/api/docs/public`; ReDoc: `/api/redoc/public`.
- Full backend OpenAPI: `/api/openapi.json`; Swagger UI: `/api/docs`.
- Health check: `GET /health`.

## Main route groups

### Auth and accounts (`/api/v1/auth/*`)

`POST /login`, `POST /refresh`, `POST /logout`, `GET /me`; role and admin user
management under `/accounts/*` (superadmin).

### Storefront (`/api/v1/site/*`)

- `GET /home/hero`, `GET /home/carousel`, `GET /home/notification`
- `GET /access/status`, `POST /access/unlock`
- `GET /navigation`
- `GET /catalog/experience`, `GET /catalog/products`
- `POST /cart/quote`
- `GET /designers`
- `GET /products/{product_path}`
- `GET /about`, `GET /questions`
- `GET /media/{asset_id}/file`

### Products and admin catalog (`/api/v1/*`)

- Public catalog: `GET /products`, `GET /products/{id}`, image/media routes.
- Admin table and facets: `GET /admin/products/table`,
  `GET /admin/products/table/facets`, `GET /admin/products/{id}`.
- Product editing: `PATCH /products/{id}`, `PATCH /admin/products/bulk`,
  manual create/edit/delete, variant edits, image upload/upload-by-url,
  preview/probe/add-by-url, bind-source-by-url, remove listing.
- View state: `POST /admin/products/mark-all-viewed`,
  `POST /admin/products/{id}/view`, `POST /admin/products/{id}/again-view`.
- Pricing example: `GET /products/pricing-example`.

### Sources and sync (`/api/v1/*`)

- `GET /sources`, `GET /pricing/sources`
- Source policy: order, logo, enabled, sync-enabled, mode, dedup-enabled,
  hide-auto-added-products, display-settings, supplier, logo patch, delete.
- Sync jobs: `POST /jobs`, `GET /jobs`, `GET /jobs/latest`,
  `GET /jobs/{id}`, `POST /jobs/{id}/cancel`; source probe/run endpoints.
- Sync uses `control.sync.*` and `control.sources.*` permissions.

### Deduplication (`/api/v1/dedup/*`)

- `GET /dedup/status`, `POST /dedup/scan`
- `GET /dedup/candidates`, `POST /dedup/merge`, `POST /dedup/reject`
- `GET /dedup/decisions`, `GET /dedup/decisions/count`,
  `POST /dedup/decisions/{id}/undo`

### Designers and taxonomy (`/api/v1/*`)

- Designer editor: `GET/PUT /admin/designers/editor`,
  `DELETE /admin/designers/{id}`, reset designer state, brand/designer
  view/again-view/mark-all-viewed, brand mapping and rename/merge endpoints.
- Taxonomy: `GET/PUT /taxonomy/state`, `GET /taxonomy/products/search`,
  `GET /admin/taxonomy/editor` and product-library/manual-products.
- Filter assignment queue endpoints under `/admin/filter-assignments/*`.

### Showcase, site content and payments

- Showcase: `GET /showcase/state`, `GET /showcase/media/{id}/file`,
  `POST /showcase/media/upload`, `PUT /showcase/state`.
- Admin showcase/catalog: `/admin/showcase/*`.
- Site content: `/admin/site-content/*` (hero, carousel, notification, about,
  questions, access settings, navigation, content media).
- Payments: `/admin/payments/*` (create/list payment links, Antilopay
  callback).

### Settings (`/api/v1/settings/*`)

- Pricing settings, suppliers, shipping rates, weight rules, filter weight
  rules, weight recalculation, settings export/import.

## Parser service internal API

`service` exposes `/api/v1/sync/*` for backend orchestration: source registry
bootstrap, source run, sync jobs, probe jobs, job status/events, event
acknowledgement and job cancellation. It is not published publicly; compose
keeps it on the internal network and authenticates calls with
`INTERNAL_API_TOKEN`.
