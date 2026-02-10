#!/usr/bin/env bash
set -e

CONTAINER_NAME="concurrent-traffic-simulation-dev-${USER}"

docker ps --format '{{.Names}}' | grep -q "^${CONTAINER_NAME}$" || {
    echo "[ERROR] Container '${CONTAINER_NAME}' is not running."
    echo "[INFO]  Start it first with: ./scripts/run.sh"
    exit 1
}

docker exec -it -u ubuntu "$CONTAINER_NAME" bash
