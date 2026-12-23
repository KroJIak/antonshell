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
  <a href="#security--reliability">Security</a> •
  <a href="#deployment">Deployment</a> •
  <a href="#context">Context</a>
</p>

> [!NOTE]
> Commercial project built to order. The source code lives in private modules; this public repository is the product and engineering showcase published with the customer's permission.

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
<p><sub>Production snapshot, December 2026.</sub></p>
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

<table>
  <tr>
    <td colspan="2">
      <img src="./docs/readme-assets/site-home.png" alt="Anton Shell storefront home page" width="100%">
    </td>
  </tr>
  <tr>
    <td colspan="2" align="center">Storefront home: editorial layout, featured collections and navigation</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/readme-assets/site-catalog.png" alt="Storefront catalog with filters" width="100%">
    </td>
    <td>
      <img src="./docs/readme-assets/site-product.png" alt="Storefront product card" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Catalog: filters by section, designer, gender and availability</td>
    <td align="center">Product card: image gallery, variants, price and availability</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/readme-assets/site-designers.png" alt="Storefront designers directory" width="100%">
    </td>
    <td>
      <img src="./docs/readme-assets/site-cart.png" alt="Storefront cart" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Designers directory with search and alphabetical navigation</td>
    <td align="center">Cart with live quote calculation</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/readme-assets/site-about.png" alt="Storefront about page" width="100%">
    </td>
    <td>
      <img src="./docs/readme-assets/admin-products.png" alt="Admin products list" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">About page with editable content</td>
    <td align="center">Admin products: table/grid views, filters, bulk actions and NEW/AGAIN badges</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/readme-assets/admin-product-card.png" alt="Admin product card" width="100%">
    </td>
    <td>
      <img src="./docs/readme-assets/admin-sources.png" alt="Admin sources and sync" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Product editor: manual presentation, price, weight, variants and images</td>
    <td align="center">Sources: registry, sync controls, per-source display policy and health</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/readme-assets/admin-dedup.png" alt="Admin deduplication" width="100%">
    </td>
    <td>
      <img src="./docs/readme-assets/admin-designers.png" alt="Admin designers and brands" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Deduplication: candidate pairs, scores, merge/reject and decision history</td>
    <td align="center">Designers: source brand mapping, merging, renaming and visibility</td>
  </tr>
  <tr>
    <td>
      <img src="./docs/readme-assets/admin-pricing.png" alt="Admin pricing settings" width="100%">
    </td>
    <td>
      <img src="./docs/readme-assets/admin-weight.png" alt="Admin weight rules" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Pricing: formula, rates, suppliers and shipping rate tables</td>
    <td align="center">Weight: keyword rules, missing weights and recalculation</td>
  </tr>
  <tr>
    <td colspan="2">
      <img src="./docs/readme-assets/admin-content.png" alt="Admin content and showcase settings" width="100%">
    </td>
  </tr>
  <tr>
    <td colspan="2" align="center">Content and showcase: hero, carousel, notifications, about, questions and site access</td>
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
    <td width="33%"><strong>Operations</strong><br>Docker Compose dev/prod topology, Dokploy deployment from `main`, health checks, memory limits, watchdog, fail2ban/sshd templates and verified backups.</td>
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
| Runtime | Docker Compose, Dokploy, Traefik, Let's Encrypt |
| Payments | Antilopay payment links and callback verification |

The backend is the single API authority: both browser clients talk only to it, and the parser service receives jobs and the runtime source registry through an internal API authenticated with a shared token. The database is owned by the backend and migrated by Alembic before services start. Public and admin routes are separated; the public OpenAPI schema exposes only storefront endpoints.

See [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md) for the full runtime model, data flows and security boundaries.

## Modules

The implementation is split into three private repositories. This public root repository keeps the compose topology, documentation, operations templates and README assets.

<table>
  <tr>
    <td width="33%"><strong>backend</strong> <sub>Private</sub><br>FastAPI application, SQLAlchemy models and repositories, Alembic migrations, auth/RBAC, catalog, dedup, pricing, weight rules, site content, payments, media and sync orchestration.</td>
    <td width="33%"><strong>frontend</strong> <sub>Private</sub><br>One React + TypeScript + Vite workspace with two entrypoints: `site` storefront and `admin` control panel, shared UI/API code and nginx configs.</td>
    <td width="33%"><strong>service</strong> <sub>Private</sub><br>Parser runtime with source-specific adapters and strategies, browser runner, weight/description enrichment, sync/probe jobs and event streaming.</td>
  </tr>
</table>

The public root contains:

```text
docker-compose.yml        production-safe base (used by Dokploy)
docker-compose.dev.yml    local ports, Adminer and dev mounts
docker-compose.prod.yml   manual production guard and required secrets
docs/                     architecture, data model, API, auth, deployment, operations
ops/                      host-level watchdog, backup, fail2ban and systemd templates
docs/assets/              README banners
docs/readme-assets/       production screenshots
LICENSE                   proprietary license
```

## Security & reliability

- **Admin auth** — HMAC-signed access/refresh tokens in HttpOnly, SameSite=Lax cookies; Secure cookies enabled in production.
- **RBAC** — one admin screen maps to read/edit permissions; superadmin has all rights; edit cannot be granted without read.
- **Rate limiting** — Redis-backed login throttling; Redis failures are logged and fail open.
- **Site access** — optional storefront password gate with its own HttpOnly cookie.
- **Media** — upload validation and size limits; storefront images are served through the backend image proxy with timeout, byte and rate limits.
- **Payments** — Antilopay callback verification with the configured public key.
- **Runtime** — every compose service has memory limits and restart policies; health checks cover backend, parser and frontends.
- **Operations** — watchdog restarts the backend before rebooting the host; daily backups include logical dump and physical volume copy with checksums; host hardening templates are sanitized for public use.
- **Deployment** — Dokploy deploys only `main`; production traffic is routed by Traefik with Let's Encrypt TLS.

See [docs/AUTH.md](./docs/AUTH.md), [docs/DEPLOYMENT.md](./docs/DEPLOYMENT.md) and [docs/OPERATIONS.md](./docs/OPERATIONS.md).

## Deployment

The platform runs in production on Docker Compose behind Dokploy and Traefik:

- Storefront: [antonshell.com](https://antonshell.com)
- Admin panel: [admin.antonshell.com](https://admin.antonshell.com)

The base `docker-compose.yml` is production-safe and has no published host ports. Local development uses `docker-compose.yml` + `docker-compose.dev.yml`; manual production runs use `docker-compose.yml` + `docker-compose.prod.yml` with required secrets. Dokploy clones the public root repository and its private submodules from the `main` branch.

Production data is backed up before migrations: `pg_dump -Fc`, volume archives (`postgres_data`, `redis_data`, `backend_uploads`), environment/compose snapshots and SHA-256 checksums.

See [docs/DEPLOYMENT.md](./docs/DEPLOYMENT.md) for the environment contract and migration procedure.

## Context

This is a commercial project built to order for the **Anton Shell** brand. The product, source code and brand materials belong to the customer; the public showcase is published with the customer's permission. The developer retains authorship of the work and the right to demonstrate it in a portfolio.

The customer's legal name and contacts are not disclosed.

Built by [KroJIak](https://github.com/KroJIak).
