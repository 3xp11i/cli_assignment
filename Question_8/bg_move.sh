#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Error: Provide one directory path."
    echo "Usage: $0 <directory>"
    exit 1
fi

DIRECTORY=$1

if [ ! -d "$DIRECTORY" ]; then
    echo "Error: '$DIRECTORY' not a directory."
    exit 1
fi

BACKUP_DIR="$DIRECTORY/backup"
mkdir -p "$BACKUP_DIR"

echo "Background File Moving"
echo "====================="
echo "From: $DIRECTORY"
echo "To: $BACKUP_DIR"
echo ""
echo "Starting moves..."
echo ""

declare -a PIDS
PROCESS_COUNT=0

for file in "$DIRECTORY"/*; do
    if [ -f "$file" ] && [ "$(basename "$file")" != "backup" ]; then
        filename=$(basename "$file")
        
        (mv "$file" "$BACKUP_DIR/$filename" && echo "Moved: $filename") &
        
        PID=$!
        PIDS+=($PID)
        ((PROCESS_COUNT++))
        
        echo "PID: $PID (File: $filename)"
    fi
done

echo ""
echo "Processes started: $PROCESS_COUNT"
echo ""

if [ $PROCESS_COUNT -gt 0 ]; then
    echo "Waiting..."
    wait
    echo "All done!"
else
    echo "No files to move."
fi

echo ""
echo "Files moved to: $BACKUP_DIR"

exit 0
