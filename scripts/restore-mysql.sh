#!/usr/bin/env bash
set -e

if [ -z "$1" ]; then
  echo "Usage: ./scripts/restore-mysql.sh <dump_file.sql>"
  exit 1
fi

DUMP_FILE="$1"

echo ">>> Restoring database from $DUMP_FILE..."
docker exec -i ${MYSQL_CONTAINER_NAME} \
  mysql -u${MYSQL_USER} -p${MYSQL_PASSWORD} ${MYSQL_DATABASE} < "$DUMP_FILE"

echo ">>> Restore complete."
