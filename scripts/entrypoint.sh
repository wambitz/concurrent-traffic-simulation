#!/bin/bash
set -e

HOST_UID=${HOST_UID:-1000}
HOST_GID=${HOST_GID:-1000}
CONTAINER_USER=ubuntu

groupmod -g $HOST_GID $CONTAINER_USER 2>/dev/null || true

CURRENT_UID=$(id -u $CONTAINER_USER)
CURRENT_GID=$(id -g $CONTAINER_USER)

if [ "$CURRENT_UID" != "$HOST_UID" ] || [ "$CURRENT_GID" != "$HOST_GID" ]; then
    usermod -u $HOST_UID -g $HOST_GID $CONTAINER_USER || exit 1
fi

chown -R $HOST_UID:$HOST_GID /home/$CONTAINER_USER 2>/dev/null || true
[ -d "/workspaces" ] && chown -R $HOST_UID:$HOST_GID /workspaces 2>/dev/null || true

exec sudo -u $CONTAINER_USER --preserve-env=PATH "$@"
