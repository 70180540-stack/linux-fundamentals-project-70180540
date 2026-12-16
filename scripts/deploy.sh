#!/usr/bin/env bash
set -euo pipefail

APP_NAME="robotics-portfolio"
IMAGE_NAME="robotics-portfolio:latest"
PORT="80"

echo "[1/4] Fixing file and directory permissions in site/..."
find site -type d -exec chmod 755 {} +
find site -type f -exec chmod 644 {} +

echo "[2/4] Building Docker image ($IMAGE_NAME)..."
docker build -t "$IMAGE_NAME" .

echo "[3/4] Replacing running container ($APP_NAME)..."
if [ "$(docker ps -aq -f name=^/${APP_NAME}$)" ]; then
  docker rm -f "$APP_NAME"
fi

docker run -d \
  --name "$APP_NAME" \
  --restart unless-stopped \
  -p "${PORT}:80" \
  "$IMAGE_NAME"

echo "[4/4] Verifying deployment..."
sleep 2
curl -fsS "http://localhost:${PORT}/health.txt" && echo " -> Deployment healthy!"
