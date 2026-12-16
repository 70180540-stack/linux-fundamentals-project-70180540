#!/bin/bash
# Creates a timestamped tar.gz backup of site/ in ~/backups and retains only the last 3 backups.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
SOURCE_DIR="${1:-$PROJECT_DIR/site}"
BACKUP_DIR="$HOME/backups"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source directory $SOURCE_DIR does not exist." >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR" || { echo "Error: Cannot create $BACKUP_DIR" >&2; exit 2; }

TIMESTAMP=$(date "+%Y%m%d_%H%M%S")
ARCHIVE="$BACKUP_DIR/site_backup_$TIMESTAMP.tar.gz"

if ! tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then
  echo "Error: Backup archive creation failed." >&2
  exit 3
fi

# Keep only the 3 most recent backups
ls -1t "$BACKUP_DIR"/site_backup_*.tar.gz 2>/dev/null | tail -n +4 | xargs -r rm -f

echo "Backup created: $ARCHIVE"
exit 0
