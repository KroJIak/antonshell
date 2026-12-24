# Deployment

## Live product

The product is live at [antonshell.com](https://antonshell.com). Browse the
catalog, explore the collections and place an order if you like.

## Compose files

The repository uses three compose files:

| File | Purpose |
|------|---------|
| `docker-compose.yml` | production-safe base: no published host ports, no Adminer |
| `docker-compose.dev.yml` | local development: publishes services on `127.0.0.1` and adds Adminer |
| `docker-compose.prod.yml` | manual production guard: requires secrets and forces secure cookies |

Local run:

```bash
cp .env.example .env
docker compose -f docker-compose.yml -f docker-compose.dev.yml up --build
```

Local endpoints (default ports):

- storefront: `http://127.0.0.1:10530`
- control panel: `http://127.0.0.1:10531`
- backend: `http://127.0.0.1:10510`
- parser service: `http://127.0.0.1:10520`
- Adminer: `http://127.0.0.1:10550`
- PostgreSQL: `127.0.0.1:10540`

Manual production run behind an HTTPS terminator:

```bash
docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d --build
```

## Environment

Key variables (see `.env.example`):

- `POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB`, `POSTGRES_HOST` — database
  connection (defaults: `antonshell`, `antonshell_password`, `antonshell_db`,
  `postgres`).
- `ADMIN_SUPERUSER_LOGIN`, `ADMIN_SUPERUSER_PASSWORD` — bootstrap superadmin.
- `ADMIN_TOKEN_SECRET` — HMAC secret for admin tokens.
- `INTERNAL_API_TOKEN` — backend ↔ parser service shared secret.
- `CORS_ALLOWED_ORIGINS` — comma-separated allowed origins.
- `ADMIN_AUTH_COOKIE_SECURE` — `true` on HTTPS, `false` locally.
- `PUBLIC_SITE_URL` — public storefront URL used by the frontend build.
- `PRICING_BYBIT_*` — Bybit rate refresh worker settings.
- `ANTILOPAY_*` — payment integration credentials and return URLs.
