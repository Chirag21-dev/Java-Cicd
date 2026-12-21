#!/bin/bash

set -e

IMAGE_NAME="${DOCKER_IMAGE:?DOCKER_IMAGE is required}"
CONTAINER_NAME="myapp"

echo "Starting deployment..."

# Pull Docker image
docker pull "$IMAGE_NAME"

# Stop existing container
docker stop "$CONTAINER_NAME" || true

# Remove existing container
docker rm "$CONTAINER_NAME" || true

# Run new container
docker run -d \
    --name "$CONTAINER_NAME" \
    -p 8081:8080 \
    --restart unless-stopped \
    "$IMAGE_NAME"

# Verify container is running
sleep 5

if [ "$(docker inspect -f '{{.State.Running}}' "$CONTAINER_NAME")" = "true" ]; then
    echo "Deployment Successful!"
else
    echo "Deployment Failed!"
    exit 1
fi
