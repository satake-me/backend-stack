#!/usr/bin/env bash

set -e

POSTGRES_FILE="docker-compose.postgres.yml"
PORTAINER_FILE="docker-compose.portainer.yml"

echo "Bringing up all services..."
podman-compose \
  -f "$POSTGRES_FILE" \
  -f "$PORTAINER_FILE" \
  up -d

echo
echo ":: All services started successfully!"
