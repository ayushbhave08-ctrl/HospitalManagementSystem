#!/bin/bash
# Automated MySQL Database Dump Script with 7-Day Retention
set -euo pipefail

BACKUP_DIR="./backups"
CONTAINER_NAME="hms-mysql-db"
DB_NAME="${DB_NAME:-hospital_db}"
DB_USER="${DB_USER:-root}"
DB_PASSWORD="${DB_PASSWORD:-root123}"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="${BACKUP_DIR}/${DB_NAME}_${TIMESTAMP}.sql.gz"

mkdir -p "$BACKUP_DIR"
echo "[$(date)] Starting MySQL backup for${DB_NAME}..."
docker exec "$CONTAINER_NAME" mysqldump -u"$DB_USER" -p"$DB_PASSWORD" "$DB_NAME" \vert{} gzip > "$BACKUP_FILE"

# Retain backups for 7 days
find "$BACKUP_DIR" -type f -name "*.sql.gz" -mtime +7 -delete
echo "[$(date)] Backup completed:${BACKUP_FILE}"
