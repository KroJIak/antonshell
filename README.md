<p align="right">
  <img alt="English" src="https://img.shields.io/badge/English-111111?style=for-the-badge&logo=googletranslate&logoColor=white">
  <a href="./docs/README.ru.md"><img alt="Русский" src="https://img.shields.io/badge/%D0%A0%D1%83%D1%81%D1%81%D0%BA%D0%B8%D0%B9-c2410c?style=for-the-badge&logo=googletranslate&logoColor=white"></a>
</p>

<p align="center">
  <br>
  <img src="./docs/assets/banner.png" alt="Anton Shell — multi-source fashion catalog platform" width="100%">
</p>

<p align="center">
  <strong>Multi-source fashion catalog. One storefront. One control panel.</strong>
</p>

<p align="center">
  <img alt="FastAPI" src="https://img.shields.io/badge/backend-FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white">
  <img alt="React" src="https://img.shields.io/badge/frontend-React%20%2B%20TypeScript-3178c6?style=for-the-badge&logo=react&logoColor=white">
  <img alt="PostgreSQL" src="https://img.shields.io/badge/database-PostgreSQL-4169e1?style=for-the-badge&logo=postgresql&logoColor=white">
  <img alt="Redis" src="https://img.shields.io/badge/runtime-Redis-dc382d?style=for-the-badge&logo=redis&logoColor=white">
  <img alt="Docker Compose" src="https://img.shields.io/badge/deploy-Docker%20Compose-2496ed?style=for-the-badge&logo=docker&logoColor=white">
  <img alt="Commercial project" src="https://img.shields.io/badge/commercial-project%20built%20to%20order-111111?style=for-the-badge">
  <img alt="Private source" src="https://img.shields.io/badge/source-private%20modules-111111?style=for-the-badge">
</p>

<p align="center">
  <a href="#what-it-is">What it is</a> •
  <a href="#gallery">Gallery</a> •
  <a href="#features">Features</a> •
  <a href="#architecture">Architecture</a> •
  <a href="#modules">Modules</a> •
  <a href="#live-product">Live product</a> •
  <a href="#context">Context</a>
</p>

> [!NOTE]
> Commercial project built to order. The source code lives in private modules; this public repository is the product and engineering showcase.

<div align="center">
<table align="center">
  <tr>
    <td align="center"><strong>28</strong><br>sources</td>
    <td align="center"><strong>25k+</strong><br>products</td>
    <td align="center"><strong>931</strong><br>designers</td>
    <td align="center"><strong>148k+</strong><br>source images</td>
    <td align="center"><strong>10</strong><br>admin sections</td>
  </tr>
</table>
</div>

## What it is

**Anton Shell** is a multi-source fashion catalog platform for a curated clothing storefront. It collects products from external online stores, turns them into a single catalog with a clean product model, and gives the operator a full control panel for merchandising, pricing and content.

The platform covers the whole path:

- **Source sync** — parser adapters collect listings, variants, prices, images and descriptions from external stores; sync jobs stream progress and results back to the backend.
- **Catalog curation** — products, source listings, manual presentation, variants, images, designers, filters and custom catalogs are stored as separate layers.
- **Deduplication** — candidate pairs are scored by designer, title, price, handle and SKU signals; the operator merges or rejects pairs and can undo decisions.
- **Pricing and weight** — a configurable RUB pricing formula uses Bybit USDT/RUB rates, supplier shipping rates, customs, fees, taxes, markup and rounding; weight rules fill missing weights by title keywords.
- **Storefront** — catalog with filters and sorting, product cards, designers, cart quote, about and questions pages, editable content blocks and an optional site password gate.
- **Admin panel** — 10 sections: products, deduplication, showcase structure, designers, sources, pricing, payments, weight, content and security.

## Gallery

<p align="center"><sub>Storefront</sub></p>

<table>
  <tr>
    <td colspan="2">
      <img src="./docs/assets/site-home.png" alt="Anton Shell storefront home page" width="100%">
    </td>
  </tr>
  <tr>
    <td colspan="2" align="center">Storefront home: editorial layout, featured collections and navigation</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/assets/site-catalog.png" alt="Storefront catalog with filters" width="100%">
    </td>
    <td>
      <img src="./docs/assets/site-product.png" alt="Storefront product card" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Catalog: filters by section, designer, gender and availability</td>
    <td align="center">Product card: image gallery, variants, price and availability</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/assets/site-designers.png" alt="Storefront designers directory" width="100%">
    </td>
    <td>
      <img src="./docs/assets/site-cart.png" alt="Storefront cart" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Designers directory with search and alphabetical navigation</td>
    <td align="center">Cart with live quote calculation</td>
  </tr>
  <tr>
    <td colspan="2">
      <img src="./docs/assets/site-about.png" alt="Storefront about page" width="100%">
    </td>
  </tr>
  <tr>
    <td colspan="2" align="center">About page with editable content</td>
  </tr>
</table>

<p align="center"><sub>Admin panel</sub></p>

<table>
  <tr>
    <td>
      <img src="./docs/assets/admin-products.png" alt="Admin products list" width="100%">
    </td>
    <td>
      <img src="./docs/assets/admin-product-card.png" alt="Admin product card" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Admin products: table/grid views, filters, bulk actions and NEW/AGAIN badges</td>
    <td align="center">Product editor: manual presentation, price, weight, variants and images</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/assets/admin-sources.png" alt="Admin sources and sync" width="100%">
    </td>
    <td>
      <img src="./docs/assets/admin-dedup.png" alt="Admin deduplication" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Sources: registry, sync controls, per-source display policy and health</td>
    <td align="center">Deduplication: candidate pairs, scores, merge/reject and decision history</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/assets/admin-designers.png" alt="Admin designers and brands" width="100%">
    </td>
    <td>
      <img src="./docs/assets/admin-pricing.png" alt="Admin pricing settings" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Designers: source brand mapping, merging, renaming and visibility</td>
    <td align="center">Pricing: formula, rates, suppliers and shipping rate tables</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/assets/admin-weight.png" alt="Admin weight rules" width="100%">
    </td>
    <td>
      <img src="./docs/assets/admin-content.png" alt="Admin content and showcase settings" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Weight: keyword rules, missing weights and recalculation</td>
    <td align="center">Content and showcase: hero, carousel, notifications, about, questions and site access</td>
  </tr>
</table>

## Features

<table>
  <tr>
    <td width="33%"><strong>Storefront</strong><br>Catalog with filters and sorting, product cards with variants, designers directory, cart quote, about and questions pages, editable content, optional password gate.</td>
    <td width="33%"><strong>Admin panel</strong><br>Products table/grid, manual products, source sync, deduplication, designers and brands, taxonomy and showcase structure, pricing, weight, payments, content and security.</td>
    <td width="33%"><strong>Platform</strong><br>FastAPI API, PostgreSQL catalog model, Redis cache/rate limits, parser runtime with source adapters, event streaming, background rate worker, media pipeline.</td>
  </tr>
  <tr>
    <td width="33%"><strong>Sync and ingest</strong><br>Source registry, scheduled and manual sync, probe jobs, per-source run status, human-readable errors, idempotent event application and cancellation.</td>
    <td width="33%"><strong>Catalog control</strong><br>Visibility and availability as separate axes, manual price overrides and discounts, text/HTML descriptions, image stacks, filter assignment queue and custom catalogs.</td>
    <td width="33%"><strong>Merchandising</strong><br>Designer mapping and merging, brand/designer review badges, showcase categories, carousel, notifications, about photos, questions and site access settings.</td>
  </tr>
  <tr>
    <td width="33%"><strong>Deduplication</strong><br>Candidate scoring with designer, title, price, handle and SKU signals; merge/reject decisions, decision history and undo; merged products keep source lineage.</td>
    <td width="33%"><strong>Pricing</strong><br>Configurable RUB formula with Bybit rate refresh, supplier shipping brackets, customs threshold/duty/processing, payment fee, tax, markup, service surcharge and rounding.</td>
    <td width="33%"><strong>Runtime</strong><br>Docker Compose dev/prod topology, health checks, memory limits and isolated services.</td>
  </tr>
</table>

## Architecture

```mermaid
flowchart LR
  U1["Storefront browser"] --> S["frontend-site :80"]
  U2["Admin browser"] --> A["frontend-admin :80"]
  S -->|"/api/v1"| B["backend :8000"]
  A -->|"/api/v1"| B
  B --> DB[("PostgreSQL")]
  B --> R[("Redis")]
  B -->|"internal REST"| P["service :8000"]
  P -->|"HTTP / browser"| SRC["External stores"]
  W["backend-worker"] --> DB
  W -->|"rates"| BYBIT["Bybit P2P"]
```

| Layer | Stack |
|-------|-------|
| Storefront and admin | React 18, TypeScript, Vite, nginx |
| Backend API | FastAPI, Pydantic, SQLAlchemy, Alembic |
| Parser runtime | FastAPI, Python, Node.js, Chromium, Xvfb |
| Data and cache | PostgreSQL 15, Redis 7 |
| Runtime | Docker Compose, reverse proxy, TLS |
| Payments | Antilopay payment links and callback verification |

See [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md) for the full runtime model and data flows.

## Modules

The implementation is split into three private repositories. This public root repository keeps the compose topology and documentation.

<table>
  <tr>
    <td width="33%"><strong>backend</strong> <sub>Private</sub><br>FastAPI application, SQLAlchemy models and repositories, Alembic migrations, auth/RBAC, catalog, dedup, pricing, weight rules, site content, payments, media and sync orchestration.</td>
    <td width="33%"><strong>frontend</strong> <sub>Private</sub><br>One React + TypeScript + Vite workspace with two entrypoints: `site` storefront and `admin` control panel, shared UI/API code and nginx configs.</td>
    <td width="33%"><strong>service</strong> <sub>Private</sub><br>Parser runtime with source-specific adapters and strategies, browser runner, weight/description enrichment, sync/probe jobs and event streaming.</td>
  </tr>
</table>

The public root contains:

```text
docker-compose.yml        production-safe base
docker-compose.dev.yml    local ports, Adminer and dev mounts
docker-compose.prod.yml   manual production guard and required secrets
docs/                     architecture, data model, API, deployment
docs/assets/              README banner and production screenshots
LICENSE                   proprietary license
```

## Live product

The product is live at [antonshell.com](https://antonshell.com). Browse the catalog, explore the collections and place an order if you like.

See [docs/DEPLOYMENT.md](./docs/DEPLOYMENT.md) for local setup and environment notes.

## Context

This is a commercial project built to order for the **Anton Shell** brand. The product, source code and brand materials belong to the customer. The developer retains authorship of the work and the right to demonstrate it in a portfolio.

Built by [KroJIak](https://github.com/KroJIak)
