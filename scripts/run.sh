#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
PROJECT_NAME="$(basename "$PROJECT_ROOT")"
IMAGE_NAME="concurrent-traffic-simulation-dev:latest"

# Build image if it doesn't exist
docker image inspect "$IMAGE_NAME" &>/dev/null || "${SCRIPT_DIR}/build_image.sh"

docker run --rm -it \
    --hostname concurrent-traffic-simulation-devcontainer \
    --name "concurrent-traffic-simulation-dev-${USER}" \
    --env "HOST_UID=$(id -u)" \
    --env "HOST_GID=$(id -g)" \
    --env "DISPLAY=${DISPLAY}" \
    --volume "$PROJECT_ROOT:/workspaces/$PROJECT_NAME" \
    --volume "/tmp/.X11-unix:/tmp/.X11-unix" \
    --workdir "/workspaces/$PROJECT_NAME" \
    --gpus all \
    "$IMAGE_NAME"
