#!/bin/bash

# log file
 LOG_FILE="/var/log/maintenance.log"
 TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

# Logging function

log() {
	echo "[$TIMESTAMP] $1"	| tee -a "$LOG_FILE"
}

# Start 
 log "===== Maintenance started ======"

# Step 1: Run log rotation
 log "Starting log rotation..."
 /home/ubuntu/log_rotate.sh /var/log/nginx >> "$LOG_FILE" 2>&1
 log "LOG rotation done..."

# Step 2: Run backup 
 log "Starting backup..."
 /home/ubuntu/scripts/backup.sh /home/ubuntu/scripts /home/ubuntu/backups >> "$LOG_FILE"
 log "Backup done."

# End 

log "===== Maintenance complete ====="

