# Architecture

Anton Shell is a multi-source fashion catalog platform. It collects products
from external stores, turns them into one curated catalog, and exposes two web
surfaces: the public storefront and the admin control panel.

## Runtime shape

| Service | Role |
|---------|------|
| `frontend-site` | public storefront (React + Vite, served by nginx) |
| `frontend-admin` | admin control panel (same frontend workspace, separate build) |
| `backend` | FastAPI API, auth, catalog read/write models, sync orchestration |
| `backend-worker` | background Bybit rate refresh worker |
| `backend-db-init` | one-shot Alembic migration runner |
| `service` | parser runtime: source adapters, browser/HTTP extraction, sync and probe jobs |
| `postgres` | single relational source of truth |
| `redis` | login rate limiting and cache helpers |

Both browser clients talk only to `backend` through same-origin `/api/v1`.
The parser `service` does not connect to PostgreSQL; it receives the runtime
source registry and job requests through the internal backend API and returns
events/results over HTTP.

```mermaid
flowchart LR
  U1[Storefront browser] --> S[frontend-site :80]
  U2[Admin browser] --> A[frontend-admin :80]
  S -->|/api/v1| B[backend :8000]
  A -->|/api/v1| B
  B --> DB[(PostgreSQL)]
  B --> R[(Redis)]
  B -->|internal REST| P[service :8000]
  P -->|HTTP / browser| SRC[External stores]
  W[backend-worker] --> DB
  W -->|rates| BYBIT[Bybit P2P]
```

## Repository layout

The public root repository is the orchestration and documentation shell. The
implementation lives in three private submodules:

- `backend/` — FastAPI application, SQLAlchemy models and repositories,
  Alembic migrations, auth/RBAC, catalog, dedup, pricing, weight rules, site
  content, payments, media, sync orchestration.
- `frontend/` — one React + TypeScript + Vite workspace with two entrypoints:
  `site` (storefront) and `admin` (control panel), plus shared UI/API code and
  nginx configs.
- `service/` — FastAPI parser runtime with source-specific adapters/strategies,
  browser runner, weight/description enrichment, sync/probe job execution and
  event streaming.

The root repository owns the compose topology, environment contract, public
documentation, operations templates and README assets.

## Key design decisions

- **Backend is the authority.** All browser traffic goes through `backend`;
  frontend never calls `service` or the database directly.
- **One database owner.** `backend` owns the schema and Alembic migrations.
  `backend-db-init` runs migrations before application services start.
- **Parser isolation.** The parser needs Chromium, Node and long-running jobs,
  so it runs as a separate service with a narrow internal contract.
- **Two frontend targets, one codebase.** Storefront and admin share the React
  stack and build tooling, but are built and deployed independently with
  separate nginx configs.
- **Explicit public/private split.** Public API routes are separated from
  admin routes; the public OpenAPI schema exposes only storefront endpoints.
- **Layered catalog model.** Source listings, catalog products, manual
  presentation, pricing overrides and display images are separate layers, so
  sync does not overwrite manual work.
- **Bounded runtime resources.** Compose sets memory limits for every service;
  Redis-backed rate limiting protects login; image proxy limits size, timeout
  and rate.

## Data flow

1. Admin configures sources and starts a sync job.
2. `backend` forwards the job to `service`; `service` parses each enabled
   source and streams product events back.
3. `backend` ingests listings, variants, images and dedup signals, then
   updates curated products, filter assignments, pricing and showcase state.
4. Admin curates products, designers, taxonomy, showcase content, pricing,
   weight rules and site access.
5. Storefront reads the curated catalog through public `/api/v1/site/*`
   endpoints (with optional site password gate).

## Security boundaries

- Admin session cookies are HttpOnly, SameSite=Lax and Secure in production;
  access/refresh tokens are HMAC-signed.
- Permission scopes map one admin screen to read/edit rights; superadmin gets
  all rights.
- Login attempts are rate-limited in Redis.
- CORS origins are configured explicitly.
- Uploaded media is validated and stored under the backend uploads volume;
  storefront images are served through the same-origin backend proxy.
- Antilopay callbacks are verified with the configured public key.

See [AUTH.md](./AUTH.md), [API.md](./API.md), [DATA-MODEL.md](./DATA-MODEL.md)
and [DEPLOYMENT.md](./DEPLOYMENT.md).
