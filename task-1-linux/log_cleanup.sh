#!/usr/bin/env bash

set -euo pipefail

LOG_DIR="${1:-$HOME/devops-lab/logs}"
BACKUP_DIR="$HOME/devops-lab/backups"
REPORT_DIR="$HOME/devops-assessment/evidence/linux"

# Validate target directory
if [[ ! -d "$LOG_DIR" ]]; then
    echo "ERROR: Target directory does not exist."
    exit 1
fi

# Restrict operations to the test directory
if [[ "$(realpath "$LOG_DIR")" != "$(realpath "$HOME/devops-lab/logs")" ]]; then
    echo "ERROR: Only the test logs directory is allowed."
    exit 1
fi

mkdir -p "$BACKUP_DIR" "$REPORT_DIR"

RUN_ID="$(date +%Y%m%d_%H%M%S)_$$"
REPORT="$REPORT_DIR/cleanup_$RUN_ID.txt"

exec > >(tee "$REPORT") 2>&1

FAILED=0
PROCESSED=0

echo "========================================"
echo "       LOG CLEANUP REPORT"
echo "========================================"
echo "Date: $(date)"
echo "Target: $LOG_DIR"

echo
echo "===== DISK USAGE BEFORE ====="
df -h "$LOG_DIR"
du -sh "$LOG_DIR"

echo
echo "===== TOP 5 LARGEST FILES ====="
find "$LOG_DIR" -type f -printf '%s\t%p\n' |
    sort -nr |
    sed -n '1,5p' |
    numfmt --field=1 --to=iec

echo
echo "===== LOG FILES LARGER THAN 50 MiB ====="
find "$LOG_DIR" -type f -name "*.log" -size +50M

echo
echo "===== LOG FILES OLDER THAN 7 DAYS ====="
find "$LOG_DIR" -type f -name "*.log" -mmin +10080

echo
echo "===== BACKUP AND COMPRESSION ====="

RUN_BACKUP="$BACKUP_DIR/$RUN_ID"
mkdir -p "$RUN_BACKUP"

while IFS= read -r -d '' FILE; do

    NAME="$(basename "$FILE")"
    SIZE="$(stat -c '%s' "$FILE")"
    RELATIVE="${FILE#"$LOG_DIR"/}"
    BACKUP="$RUN_BACKUP/$RELATIVE"
    COMPRESSED="$FILE.gz"

    echo
    echo "File: $NAME"
    echo "Original size: $SIZE bytes"

    if [[ -e "$COMPRESSED" || -L "$COMPRESSED" ]]; then
        echo "SKIPPED: Compressed file already exists."
        continue
    fi

    mkdir -p "$(dirname "$BACKUP")"

    # Create and verify backup
    if cp -p -- "$FILE" "$BACKUP" &&
       cmp -s -- "$FILE" "$BACKUP"; then
        echo "Backup: VERIFIED"
    else
        echo "ERROR: Backup failed. Source preserved."
        FAILED=$((FAILED + 1))
        continue
    fi

    # Compress without deleting original
    TEMP_FILE="$(mktemp "$LOG_DIR/.compression.XXXXXX")"

    if gzip -c -- "$FILE" > "$TEMP_FILE" &&
       gzip -t "$TEMP_FILE" &&
       gzip -dc "$TEMP_FILE" | cmp -s -- "$BACKUP" - &&
       cmp -s -- "$FILE" "$BACKUP"; then

        if ln -- "$TEMP_FILE" "$COMPRESSED"; then
            rm -- "$TEMP_FILE"

            echo "Compression: VERIFIED"
            echo "Compressed size: $(stat -c '%s' "$COMPRESSED") bytes"

            if rm -- "$FILE"; then
                echo "Action: Original removed after verification."
                PROCESSED=$((PROCESSED + 1))
            else
                echo "ERROR: Original could not be removed."
                FAILED=$((FAILED + 1))
            fi
        else
            rm -f -- "$TEMP_FILE"
            echo "ERROR: Could not save compressed file."
            FAILED=$((FAILED + 1))
        fi
    else
        rm -f -- "$TEMP_FILE"
        echo "ERROR: Compression failed. Source preserved."
        FAILED=$((FAILED + 1))
    fi

done < <(
    find "$LOG_DIR" -type f -name "*.log" \
        -size +50M -mmin +10080 -print0
)

echo
echo "===== DISK USAGE AFTER ====="
df -h "$LOG_DIR"
du -sh "$LOG_DIR"

echo
echo "===== FINAL SUMMARY ====="
echo "Files processed: $PROCESSED"
echo "Failed operations: $FAILED"
echo "Backup directory: $RUN_BACKUP"
echo "Report: $REPORT"
echo "========================================"

if [[ "$FAILED" -gt 0 ]]; then
    exit 1
fi

echo "Cleanup completed successfully."