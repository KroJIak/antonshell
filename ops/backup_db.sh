#!/usr/bin/env bash
# Daily backup template: logical dump (pg_dump) and physical volume copy
# (pg_basebackup). Both are consistent and do not stop the site.
set -u

BACKUP_DIR="${BACKUP_DIR:-/var/backups/antonshell}"
STAMP="$(date +%Y%m%d-%H%M%S)"
PG_CONTAINER="${PG_CONTAINER:-antonshell-postgres-1}"
PG_USER="${PG_USER:-antonshell}"
PG_DB="${PG_DB:-antonshell_db}"
LOG="${BACKUP_DIR}/backup-${STAMP}.log"

mkdir -p "${BACKUP_DIR}"
exec >>"${LOG}" 2>&1

echo "=== backup started ${STAMP} ==="
df -h / | tail -1

# 1. Logical dump: restorable with pg_restore, independent of server version
#    and does not require stopping the database.
echo "--- pg_dump ---"
docker exec "${PG_CONTAINER}" pg_dump -U "${PG_USER}" -d "${PG_DB}" -Fc --no-owner --no-privileges \
  > "${BACKUP_DIR}/antonshell_db-${STAMP}.dump"
echo "pg_dump: exit=$? size=$(du -h "${BACKUP_DIR}/antonshell_db-${STAMP}.dump" | cut -f1)"

# 2. Physical volume copy: taken with pg_basebackup, so it is consistent and
#    does not require stopping the database.
echo "--- pg_basebackup ---"
docker exec "${PG_CONTAINER}" bash -c '
  rm -rf /tmp/pgbase && mkdir -p /tmp/pgbase &&
  pg_basebackup -U '"${PG_USER}"' -D /tmp/pgbase -Ft -X stream -c fast --no-password &&
  tar -C /tmp/pgbase -czf /tmp/pgbase.tar.gz .
'
docker cp "${PG_CONTAINER}:/tmp/pgbase.tar.gz" "${BACKUP_DIR}/postgres_volume-${STAMP}.tar.gz"
docker exec "${PG_CONTAINER}" rm -rf /tmp/pgbase /tmp/pgbase.tar.gz
echo "volume: size=$(du -h "${BACKUP_DIR}/postgres_volume-${STAMP}.tar.gz" | cut -f1)"

# 3. Checksums and completion marker.
cd "${BACKUP_DIR}"
sha256sum "antonshell_db-${STAMP}.dump" "postgres_volume-${STAMP}.tar.gz" > "checksums-${STAMP}.sha256"
touch "backup-${STAMP}.done"

# 4. Retention: keep two weeks of backups.
find "${BACKUP_DIR}" -maxdepth 1 -type f -name "antonshell_db-*.dump" -mtime +14 -delete
find "${BACKUP_DIR}" -maxdepth 1 -type f -name "postgres_volume-*.tar.gz" -mtime +14 -delete
find "${BACKUP_DIR}" -maxdepth 1 -type f -name "checksums-*.sha256" -mtime +14 -delete
find "${BACKUP_DIR}" -maxdepth 1 -type f -name "backup-*.log" -mtime +14 -delete

echo "=== backup finished ==="
ls -la "${BACKUP_DIR}" | tail -6
df -h / | tail -1
