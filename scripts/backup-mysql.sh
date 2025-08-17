#!/usr/bin/env bash
set -e

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="./backups/mysql_dump_$TIMESTAMP.sql"

mkdir -p backups

echo ">>> Dumping database to $BACKUP_FILE..."
docker exec -i ${MYSQL_CONTAINER_NAME} \
  mysqldump -u${MYSQL_USER} -p${MYSQL_PASSWORD} ${MYSQL_DATABASE} > "$BACKUP_FILE"

echo ">>> Backup complete."
