#!/bin/bash

 # Task 1: Input and Validation
 LOG_FILE_PATH="$1"
  
 if [ $# -ne 1 ]; then 
	 echo "Usage: ./log_analyzer.sh /var/log/file_name"
	 exit 1
 fi

 if [ ! -f "$1" ]; then
	 echo "Error: File does not exist."
	 exit 1
 fi

 # Task 2: Error count
 ERROR_COUNT=$(grep -cE 'ERROR|Failed' "$LOG_FILE_PATH")
 echo "Total error count: $ERROR_COUNT"

 # Task 3: Critical Events
 echo "----- Critical Events -----"
 KEYWORD=$(awk '/CRITICAL/ {print "Line "NR": "$0}' "$LOG_FILE_PATH")
 echo "$KEYWORD"

 # Task 4: Top 5 Error Messages
 echo "---- Top 5 Error Messages ----"
 ERROR=$(grep 'ERROR' "$LOG_FILE_PATH" | awk '{$1=$2=$3=$NF=""; print}' | sort | uniq -c | sort -rn | head -5)
 echo "$ERROR"

 # Task 5: Summary Report
 DATE=$(date +"%Y-%m-%d")
 REPORT_FILE="log_report_${DATE}.txt"
 TOTAL_LINES=$(wc -l < "$LOG_FILE_PATH")
 LOG_NAME=$(basename "$LOG_FILE_PATH")
 
 { 
	 echo "===== log Analysis Report ====="
	 echo "Date of analysis  : $DATE"
	 echo "Log file name     : $LOG_NAME"
	 echo "Total lines       : $TOTAL_LINES"
	 echo "Total errro count : $ERROR_COUNT"
	 echo ""
	 echo "----- Top 5 Error Messages -----"
	 echo "$ERROR"
	 echo ""
	 echo "----- Critical Events -----"
	 echo "$KEYWORD"
 } > "$REPORT_FILE"

 echo "Report saved to: $REPORT_FILE"

 # Task 6: Archive Processed Log
 ARCHIVE_DIR="$(dirname "$LOG_FILE_PATH")/archive"
 mkdir -p "$ARCHIVE_DIR"
 mv "$LOG_FILE_PATH" "$ARCHIVE_DIR/"
 echo "Log file moved to $ARCHIVE_DIR/"

