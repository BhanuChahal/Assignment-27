#!/usr/bin/env bash
set -euo pipefail

IMAGE="${IMAGE:-hello-docker-spring:latest}"
CONTAINER="${CONTAINER:-hello-docker}"

echo "Building $IMAGE ..."
docker build -t "$IMAGE" .

echo "Running $CONTAINER on port 8080 ..."
docker run --rm -d -p 8080:8080 --name "$CONTAINER" "$IMAGE"

echo "Waiting for app to start..."
sleep 3
echo "GET / ->"
curl -s http://localhost:8080/ || true

echo
echo "docker images:"
docker images | head

echo
echo "docker ps:"
docker ps --filter "name=$CONTAINER"
