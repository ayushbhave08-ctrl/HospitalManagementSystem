#!/bin/bash
# Container & Database Service Health Check Script
set -euo pipefail

CONTAINERS=("hms-mysql-db" "hms-java-app")

for container in "${CONTAINERS[@]}"; do
    STATUS=$(docker inspect -f '{{.State.Running}}' "$container" 2>/dev/null || echo "false")
    if [ "$STATUS" != "true" ]; then
        echo "[ALERT] Container $container is down. Restarting..."
        docker restart "$container"
    else
        echo "[OK] Container $container is running."
    fi
done
