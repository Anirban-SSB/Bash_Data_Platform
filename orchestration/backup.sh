#!/bin/bash

set -euo pipefail

source orchestration/utils.sh
source configs/db.conf

BACKUP_DIR="$ROOT_DIR/data/backups"

mkdir -p "$BACKUP_DIR"

DATE=$(date +%Y%m%d_%H%M%S)

mysqldump \
-h "$DB_HOST" \
-u "$DB_USER" \
-p"$DB_PASSWORD" \
"$DB_NAME" > "$BACKUP_DIR/db_backup_$DATE.sql"

log_info "Database backup completed"