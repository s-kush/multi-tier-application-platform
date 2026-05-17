#!/bin/sh

set -e

BACKUP_DIR="/backup/data"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

DB_DUMP_FILE="devops_db_${TIMESTAMP}.sql.gz"

mkdir -p "${BACKUP_DIR}"

env PGPASSWORD="${POSTGRES_PASSWORD}" \
pg_dump \
  -h "${POSTGRES_HOST}" \
  -U "${POSTGRES_USER}" \
  -c \
  "${POSTGRES_DB}" \
  | gzip > "${BACKUP_DIR}/${DB_DUMP_FILE}"

find "${BACKUP_DIR}" -type f -mtime +7 -delete

echo "Backup completed: ${DB_DUMP_FILE}"
