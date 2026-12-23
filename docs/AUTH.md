# Authentication and Authorization

## Admin session transport

Admin sessions use two HttpOnly cookies:

| Cookie | Purpose |
|--------|---------|
| `admin_access_token` | short-lived access token |
| `admin_refresh_token` | longer-lived refresh token |

Cookie attributes: `HttpOnly`, `SameSite=Lax`, `Path=/`,
`Secure=ADMIN_AUTH_COOKIE_SECURE` (enabled in production), `Max-Age` from the
configured TTL.

Tokens are HMAC-signed strings in JWT form (`HS256`, `ver=2`) signed with
`ADMIN_TOKEN_SECRET`. Claims include admin id, login, token type (`access` or
`refresh`), issued/expiry timestamps and a random token id.

## Endpoints

- `POST /api/v1/auth/login` — validates login/password, checks the Redis login
  rate limit and sets both cookies.
- `POST /api/v1/auth/refresh` — validates the refresh cookie and issues a new
  cookie pair.
- `POST /api/v1/auth/logout` — clears both cookies (`204`).
- `GET /api/v1/auth/me` — returns user id, login, role, superadmin flag,
  active flag and effective permissions.
- `/api/v1/auth/accounts/*` — superadmin-only role and admin user management.

## Authorization model

Protected routes use FastAPI dependencies:

- `require_admin_access` — valid access token required.
- `require_superadmin` — superadmin account required.
- `require_permission("...")` — specific permission required unless the user
  is superadmin.

Permission scopes map one admin screen to two rights (read and edit):

| Scope | Rights |
|-------|--------|
| `control.showcase` | `control.showcase.read`, `control.showcase.edit` |
| `control.sources` | `control.sources.read`, `control.sources.edit` |
| `control.sync` | `control.sync.read`, `control.sync.edit` |
| `control.dedup` | `control.dedup.read`, `control.dedup.edit` |
| `control.categories` | `control.categories.read`, `control.categories.edit` |
| `control.designers` | `control.designers.read`, `control.designers.edit` |
| `control.pricing` | `control.pricing.read`, `control.pricing.edit` |
| `control.weight` | `control.weight.read`, `control.weight.edit` |
| `control.payments` | `control.payments.read`, `control.payments.edit` |
| `control.content` | `control.content.read`, `control.content.edit` |
| `control.site_access` | `control.site_access.read`, `control.site_access.edit` |
| `control.settings_transfer` | `control.settings_transfer.read`, `control.settings_transfer.edit` |

An edit right is not granted without the corresponding read right.

## Frontend session behavior

The admin client uses an authenticated fetch wrapper with
`credentials: "include"`. On `401` it calls `/auth/refresh` once and retries
the original request; on refresh failure it clears session hints and notifies
the app. `/auth/*` requests are not auto-refreshed.

## Site password gate

The storefront can optionally be protected by a site access password. The
unlock endpoint sets an HttpOnly `site_access_token` cookie (Secure follows
`ADMIN_AUTH_COOKIE_SECURE`), and guarded `/api/v1/site/*` endpoints require a
valid token. `GET /api/v1/site/access/status` reports whether the gate is
enabled and whether the current visitor has access.

## Runtime notes

- `ADMIN_TOKEN_SECRET`, superadmin credentials and `INTERNAL_API_TOKEN` must be
  set explicitly in production.
- Login rate limiting is stored in Redis and fails open if Redis is
  unavailable (errors are logged).
- `ADMIN_AUTH_COOKIE_SECURE=true` is required on HTTPS; local development uses
  `false`.
