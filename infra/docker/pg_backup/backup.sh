#!/usr/bin/env bash
set -euo pipefail

DATE=$(date +"%Y-%m-%d_%H-%M")
BACKUP_DIR="/backups"
DB="${POSTGRES_DB:-daasty}"
USER="${POSTGRES_USER:-daasty_user}"
HOST="${POSTGRES_HOST:-postgres}"

mkdir -p "$BACKUP_DIR"

echo "[backup] starting: $DATE"
pg_dump -h "$HOST" -U "$USER" -d "$DB" | gzip > "$BACKUP_DIR/${DB}_${DATE}.sql.gz"
echo "[backup] done: $BACKUP_DIR/${DB}_${DATE}.sql.gz"

find "$BACKUP_DIR" -type f -name "*.sql.gz" -mtime +14 -delete
echo "[backup] cleanup done"
