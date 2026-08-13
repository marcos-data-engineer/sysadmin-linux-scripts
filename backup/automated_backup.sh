#!/bin/bash
# ==============================================================================
# Script Name: automated_backup.sh
# Description: Creates timestamped compressed tarball backups of specified 
#              directories, logs execution, and cleans up old archives.
# Author: Marcos Vasconcellos de Andrade
# ==============================================================================

# Configuration
SOURCE_DIRS=("/etc" "/var/log")              # Directories to back up
BACKUP_DIR="/var/backups/sysadmin"          # Backup destination directory
RETENTION_DAYS=7                             # Days to retain old backups
TIMESTAMP=$(date +'%Y-%m-%d_%H%M%S')
BACKUP_FILE="${BACKUP_DIR}/backup_${TIMESTAMP}.tar.gz"
LOG_FILE="${BACKUP_DIR}/backup_history.log"

# Ensure target backup directory exists
mkdir -p "$BACKUP_DIR"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Starting automated backup operation..." | tee -a "$LOG_FILE"

# Create compressed tarball archive
tar -czf "$BACKUP_FILE" "${SOURCE_DIRS[@]}" 2>> "$LOG_FILE"

# Check execution success
if [ $? -eq 0 ]; then
    FILE_SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] SUCCESS: Backup created at $BACKUP_FILE (Size: $FILE_SIZE)" | tee -a "$LOG_FILE"
else
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ERROR: Backup process failed!" | tee -a "$LOG_FILE"
    exit 1
fi

# Retention policy: Delete files older than $RETENTION_DAYS
echo "[$(date '+%Y-%m-%d %H:%M:%S')] Cleaning up archives older than $RETENTION_DAYS days..." | tee -a "$LOG_FILE"
find "$BACKUP_DIR" -type f -name "backup_*.tar.gz" -mtime +$RETENTION_DAYS -exec rm -f {} \; -print >> "$LOG_FILE"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Backup cycle complete." | tee -a "$LOG_FILE"