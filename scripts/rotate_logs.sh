#!/bin/bash
# Automated Log Rotation & Archival Script
set -euo pipefail

LOG_DIR="./logs"
ARCHIVE_DIR="./logs/archive"
MAX_SIZE_KB=5120

mkdir -p "$LOG_DIR" "$ARCHIVE_DIR"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")

for logfile in "$LOG_DIR"/*.log; do
    [ -e "$logfile" ] || continue
    FILE_SIZE=$(du -k "$logfile" | cut -f1)
    if [ "$FILE_SIZE" -ge "$MAX_SIZE_KB" ]; then
        BASENAME=$(basename "$logfile")
        gzip -c "$logfile" > "${ARCHIVE_DIR}/${BASENAME}_${TIMESTAMP}.gz"
        : > "$logfile"
        echo "[$(date)] Rotated $BASENAME (${FILE_SIZE} KB)"
    fi
done

find "$ARCHIVE_DIR" -type f -name "*.gz" -mtime +14 -delete
