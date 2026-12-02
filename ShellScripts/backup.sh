#!/bin/bash
# Author: Saksham Khandelwal
# Creates a compressed, timestamped backup of a folder.

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: folder '$1' does not exist."
    exit 1
fi

SOURCE=$(realpath "$1")
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE="backup_$TIMESTAMP.tar.gz"
LOG="$BACKUP_DIR/backup.log"

mkdir -p "$BACKUP_DIR"

if tar -czf "$BACKUP_DIR/$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_DIR/$ARCHIVE" | cut -f1)
    echo "Success: created $ARCHIVE (size: $SIZE)"
    echo "$TIMESTAMP SUCCESS $ARCHIVE $SIZE $SOURCE" >> "$LOG"
else
    echo "Error: backup failed."
    echo "$TIMESTAMP FAILED $SOURCE" >> "$LOG"
    exit 1
fi
