#!/bin/bash
# Builds the Docker image, replaces the old container, and verifies health.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
IMAGE_NAME="${1:-mysite:1.0}"
CONTAINER_NAME="portfolio-web"

if [ ! -f "$PROJECT_DIR/Dockerfile" ] || [ ! -d "$PROJECT_DIR/site" ]; then
  echo "Error: Dockerfile or site/ directory missing in $PROJECT_DIR" >&2
  exit 1
fi

cd "$PROJECT_DIR" || exit 1

echo "Building Docker image $IMAGE_NAME..."
if ! docker build -t "$IMAGE_NAME" .; then
  echo "Error: Docker build failed." >&2
  exit 2
fi

docker rm -f "$CONTAINER_NAME" >/dev/null 2>&1 || true

echo "Starting container $CONTAINER_NAME..."
if ! docker run -d --name "$CONTAINER_NAME" --restart unless-stopped -p 80:80 "$IMAGE_NAME"; then
  echo "Error: Failed to start container $CONTAINER_NAME." >&2
  exit 3
fi

sleep 2
"$SCRIPT_DIR/healthcheck.sh" "http://localhost/health.txt"
exit $?
