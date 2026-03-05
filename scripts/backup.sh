#!/bin/bash

SOURCE="$1"
DESTINATION="$2"
LOG_FILE="logs/backup.log"

log() {
    local message="$1"
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $message" >> "$LOG_FILE"
}

if [ ! -d "$DESTINATION" ]; then
    echo "Destination directory does not exist. Creating it..."
    mkdir -p "$DESTINATION"
fi

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")

ARCHIVE_NAME="backup_${SOURCE}_${TIMESTAMP}.tar.gz"

if tar -czf "$DESTINATION/$ARCHIVE_NAME" "$SOURCE" 2>/dev/null; then
    echo "Backup created successfully: $DESTINATION/$ARCHIVE_NAME"
else
    echo "Error creating backup"
    exit 1
fi

