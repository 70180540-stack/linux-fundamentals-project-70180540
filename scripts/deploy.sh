#!/usr/bin/env bash
set -euo pipefail

APP_NAME="robotics-portfolio"
IMAGE_NAME="robotics-portfolio:latest"
PORT="80"

echo "[1/4] Setting permissions..."
find site -type d -exec chmod 755 {} +
find site -type f -exec chmod 644 {} +

echo "[2/4] Building Docker image ($IMAGE_NAME)..."
docker build --no-cache -t "$IMAGE_NAME" .

echo "[3/4] Replacing running container ($APP_NAME)..."
docker ps -a --filter "publish=80" -q | xargs -r docker rm -f
docker rm -f "$APP_NAME" 2>/dev/null || true

docker run -d \
  --name "$APP_NAME" \
  --restart unless-stopped \
  -p "${PORT}:80" \
  "$IMAGE_NAME"

echo "[4/4] Verifying live health endpoint..."
sleep 2
curl -fsS "http://localhost:${PORT}/health.txt" && echo " -> Deployment healthy!"
