# Operations templates

This directory contains host-level hardening and maintenance templates. Docker
Compose does not deploy them; install them manually on the server.

| File | Host path | Purpose |
|------|-----------|---------|
| `site-watchdog.sh` | `/usr/local/bin/site-watchdog.sh` | checks the backend, restarts its container, then reboots the host |
| `systemd/site-watchdog.service` | `/etc/systemd/system/` | runs the watchdog check |
| `systemd/site-watchdog.timer` | `/etc/systemd/system/` | timer: one check per minute |
| `systemd/docker-prune.service` | `/etc/systemd/system/` | removes unused images, builds and volumes |
| `systemd/docker-prune.timer` | `/etc/systemd/system/` | timer: cleanup once a day |
| `systemd/10-docker-limits.conf` | `/etc/systemd/system/docker.service.d/` | Docker memory limits and swap disabled |
| `ssh/98-antonshell-resilience.conf` | `/etc/ssh/sshd_config.d/` | headroom for port scans on port 22 |
| `fail2ban/dokploy-sshd.local` | `/etc/fail2ban/jail.d/` | sshd jail: 30 min ban, 5 attempts |
| `fail2ban/sshd-antonshell.local` | `/etc/fail2ban/filter.d/` | bans only login brute force, not connection drops |
| `backup_db.sh` | `/usr/local/bin/backup_db.sh` | database backup: logical dump and volume copy |
| `systemd/backup-db.service` | `/etc/systemd/system/` | runs the backup |
| `systemd/backup-db.timer` | `/etc/systemd/system/` | timer: backup once a day |

Container names and paths in the scripts are environment-overridable
(`PG_CONTAINER`, `PG_USER`, `PG_DB`, `BACKUP_DIR`, `BACKEND_CONTAINER`).
Set them for the actual deployment instead of editing the templates.

## Install

```bash
install -m 0755 site-watchdog.sh /usr/local/bin/site-watchdog.sh
install -m 0644 systemd/site-watchdog.service /etc/systemd/system/site-watchdog.service
install -m 0644 systemd/site-watchdog.timer /etc/systemd/system/site-watchdog.timer
install -m 0644 systemd/docker-prune.service /etc/systemd/system/docker-prune.service
install -m 0644 systemd/docker-prune.timer /etc/systemd/system/docker-prune.timer
mkdir -p /etc/systemd/system/docker.service.d
install -m 0644 systemd/10-docker-limits.conf /etc/systemd/system/docker.service.d/10-docker-limits.conf

systemctl daemon-reload
systemctl enable --now site-watchdog.timer docker-prune.timer
systemctl restart docker
```

SSH hardening and fail2ban are installed separately. Keep the existing
Dokploy drop-in next to the new file and reload sshd without dropping active
sessions.

```bash
install -m 0644 ssh/98-antonshell-resilience.conf /etc/ssh/sshd_config.d/98-antonshell-resilience.conf
sshd -t && systemctl reload ssh

install -m 0644 fail2ban/sshd-antonshell.local /etc/fail2ban/filter.d/sshd-antonshell.local
install -m 0644 fail2ban/dokploy-sshd.local /etc/fail2ban/jail.d/dokploy-sshd.local
fail2ban-client reload
```

The backup script writes a logical `pg_dump` and a physical volume archive to
`BACKUP_DIR` (default `/var/backups/antonshell`) and keeps two weeks of
history.

```bash
install -m 0755 backup_db.sh /usr/local/bin/backup_db.sh
install -m 0644 systemd/backup-db.service /etc/systemd/system/backup-db.service
install -m 0644 systemd/backup-db.timer /etc/systemd/system/backup-db.timer
systemctl daemon-reload
systemctl enable --now backup-db.timer
```

## Check

```bash
systemctl list-timers | grep -E "site-watchdog|docker-prune|backup-db"
/usr/local/bin/site-watchdog.sh; echo $?   # 0 means the backend answers
cat /var/lib/site-watchdog/failures        # failed check counter
tail -f /var/log/site-watchdog.log
```
