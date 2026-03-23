#!/bin/bash

# Arguments 
 
 SRC_DIR="$1"
 DEST_DIR="$2"

# Validate arguments count 

 if [ "$#" -ne 2 ]; then 
	 echo "Usage: $0 <source_dir> <backup_destination>"
	 exit 1
 fi

# Check source exists

 if [ ! -d "$SRC_DIR" ]; then 
	 echo "Error: Source directory '$SRC_DIR' does not exist."
	 exit 1
 fi

# Create destination if missing 

 mkdir -p "$DEST_DIR"

# Create timestamp and archive name

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup-${TIMESTAMP}.tar.gz"
BACKUP_FILE="${DEST_DIR}/${ARCHIVE_NAME}"

# create the .tar.gz archive

 tar -czf "$BACKUP_FILE" -C "$(dirname "$SRC_DIR")" "$(basename "$SRC_DIR")"

# Verify archive was created successfully

 if [ ! -f "$BACKUP_FILE" ]; then 
	 echo "Error: Backup failed. Archive was not created."
	 exit 1
 fi

# Print archive name and size

 ARCHIVE_SIZE=$(du -sh "$BACKUP_FILE" | cut -f1)
 echo "Backup successful!"
 echo "Archive : $BACKUP_FILE"
 echo "Size : $ARCHIVE_SIZE"

# Delete backups older than 14 days

 find "$DEST_DIR" -name "backup-*.tar.gz" -mtime +14 -delete
 echo "Cleanup done."

