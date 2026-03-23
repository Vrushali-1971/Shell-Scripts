#!/bin/bash

set -euo pipefail

 # Take directory as Argument
 
 LOG_DIR="$(1:-)"

 # Check if argument is provided
 
 if [ -z "$LOG_DIR" ]; then
	 echo "Usage: $0 <log_directory>"
	 exit 1
 fi

 # Check if directory exists
 
 if [ ! -d "$LOG_DIR" ]; then 
	 echo "Error: Directory does not exist."
	 exit 1
 fi

  echo "Starting log rotation in $LOG_DIR"

 # Find .log files older than 7 days 
 
 log_files=$(find "$LOG_DIR" -type f -name "*.log" -mtime +7)
 
 comress_count=$(echo "$log_files" | grep -c . || true )

# Compress them 

for file in $log_files; do
	gzip "$file"
done

# Find .gz files older than 30 days

 gz_files=$(find "$LOG_DIR" -type f -name "*.gz" -mtime +30)
 delete_count=$(echo "$gz_files" | grep -c . || true)

 # Delete them 
 
 for file in $gz_files; do 
	 rm "$file"
 done

 echo "Log rotation complete."
 echo "Files compressed: $compress_count"
 echo "Files deleted: $delete_count"
