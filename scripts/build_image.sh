#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
DOCKERFILE_PATH="${PROJECT_ROOT}/Dockerfile"
IMAGE_TAG="concurrent-traffic-simulation-dev:latest"

echo "[INFO] Building Docker image: ${IMAGE_TAG}"
docker build -f "${DOCKERFILE_PATH}" -t "${IMAGE_TAG}" "${PROJECT_ROOT}"
