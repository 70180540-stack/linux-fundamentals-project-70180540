#!/bin/bash
# Checks HTTP status of /health.txt, logs result with timestamp, and exits 0 if 200 else 1.

URL="${1:-http://localhost/health.txt}"
LOG_FILE="$HOME/healthcheck.log"

if [ -z "$URL" ]; then
  echo "Error: Target URL is empty." >&2
  exit 2
fi

STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

if [ "$STATUS" = "200" ]; then
  echo "$TIMESTAMP - HEALTHY (HTTP $STATUS) - $URL" >> "$LOG_FILE"
  echo "Health check passed (HTTP 200)."
  exit 0
else
  echo "$TIMESTAMP - UNHEALTHY (HTTP $STATUS) - $URL" >> "$LOG_FILE"
  echo "Error: Health check failed with HTTP status $STATUS" >&2
  exit 1
fi
