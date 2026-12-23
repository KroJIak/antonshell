# Deployment

## Compose files

The repository uses three compose files:

| File | Purpose |
|------|---------|
| `docker-compose.yml` | production-safe base: no host ports, no Adminer; used by Dokploy |
| `docker-compose.dev.yml` | local development: publishes services on `127.0.0.1` and adds Adminer |
| `docker-compose.prod.yml` | manual production guard: requires secrets and forces secure cookies |

Local run:

```bash
cp .env.example .env
docker compose -f docker-compose.yml -f docker-compose.dev.yml up --build
```

Local endpoints (default ports):

- storefront: `http://127.0.0.1:10530`
- admin: `http://127.0.0.1:10531`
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

## Dokploy and domains

Production runs in Dokploy on the server with two domains:

- `antonshell.com` → `frontend-site` port `80`
- `admin.antonshell.com` → `frontend-admin` port `80`

Dokploy deploys the base `docker-compose.yml` from the `main` branch of the
public root repository and clones submodules. TLS is terminated by Traefik
with Let's Encrypt certificates. The base file exposes services only on the
internal compose network; Traefik routes to the frontend containers.

Source code submodules are private; Dokploy's GitHub integration must have
access to the private module repositories to build them.

## Backup and migration

Before any production migration, take a full backup on the laptop:

- `pg_dump -Fc` of the database;
- tar archives of `postgres_data`, `redis_data` and `backend_uploads` volumes;
- `.env`, generated compose file and Docker inspect metadata;
- SHA-256 checksums and verification of the dump/archives.

For the production rename/migration: stop the old stack, copy volume data to
the new compose project's volumes, verify database ownership/names, start the
new stack, switch domains and check storefront/admin/API/data. Keep the old
project stopped until verification is complete.
