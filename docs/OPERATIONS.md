# Operations

Host-level templates live in `ops/`. They are not deployed by Docker Compose
and contain no server-specific addresses; set container names, paths and
allowed IPs through environment variables or local overrides.

## Templates

- `ops/site-watchdog.sh` — checks the backend health endpoint through the
  container network, restarts the backend container after repeated failures,
  and reboots the host only after a longer failure streak. It postpones reboot
  while a build or deploy is running.
- `ops/systemd/*` — systemd units and timers for the watchdog, daily Docker
  cleanup and backup, plus Docker memory limits with swap disabled.
- `ops/fail2ban/*` — sshd jail/filter templates: ban only login brute force,
  not connection drops.
- `ops/ssh/98-antonshell-resilience.conf` — sshd connection headroom for port
  scans.
- `ops/backup_db.sh` — daily logical `pg_dump` plus physical `pg_basebackup`
  volume archive with checksums and 14-day retention.

## Backup verification

After a backup run, verify:

```bash
sha256sum -c checksums-<stamp>.sha256
pg_restore --list <db-dump>
tar -tzf postgres_volume-<stamp>.tar.gz >/dev/null
```

For critical migrations, copy the backup to a separate machine and verify the
dump can be read with `pg_restore --list`.

## Health and limits

- Every compose service has a memory limit and a restart policy.
- Backend, parser service and frontend containers expose health checks; the
  backend `/health` endpoint is used by compose and the watchdog.
- Image proxy timeouts, size limits and per-minute rate limits are configurable
  through environment variables.
- Redis login rate limiting is best-effort; Redis failures are logged and do
  not block login.
- Container logs should be checked after deploys and sync runs; the watchdog
  log is at `/var/log/site-watchdog.log` by default.
