#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Error: Please provide log file name."
    exit 1
fi

LOG_FILE=$1

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: File '$LOG_FILE' does not exist."
    exit 1
fi

if [ ! -r "$LOG_FILE" ]; then
    echo "Error: File '$LOG_FILE' is not readable."
    exit 1
fi

CURRENT_DATE=$(date +%Y%m%d)
REPORT_FILE="logsummary_${CURRENT_DATE}.txt"

TOTAL_ENTRIES=$(wc -l < "$LOG_FILE")

INFO_COUNT=$(grep -c " INFO " "$LOG_FILE" || echo 0)
WARNING_COUNT=$(grep -c " WARNING " "$LOG_FILE" || echo 0)
ERROR_COUNT=$(grep -c " ERROR " "$LOG_FILE" || echo 0)

MOST_RECENT_ERROR=$(grep " ERROR " "$LOG_FILE" | tail -1)

echo "Log Analysis Report"
echo "=================="
echo "Log file: $LOG_FILE"
echo "Total entries: $TOTAL_ENTRIES"
echo "INFO: $INFO_COUNT"
echo "WARNING: $WARNING_COUNT"
echo "ERROR: $ERROR_COUNT"
echo ""
echo "Most recent ERROR:"
if [ -n "$MOST_RECENT_ERROR" ]; then
    echo "$MOST_RECENT_ERROR"
else
    echo "No ERROR messages found."
fi

{
    echo "Log Summary Report - $(date)"
    echo "==========================================="
    echo ""
    echo "Log File: $LOG_FILE"
    echo ""
    echo "STATISTICS:"
    echo "Total entries: $TOTAL_ENTRIES"
    echo "INFO: $INFO_COUNT"
    echo "WARNING: $WARNING_COUNT"
    echo "ERROR: $ERROR_COUNT"
    echo ""
    echo "Most recent ERROR:"
    if [ -n "$MOST_RECENT_ERROR" ]; then
        echo "$MOST_RECENT_ERROR"
    else
        echo "No ERROR messages found."
    fi
    echo ""
    echo "All entries:"
    cat "$LOG_FILE"
} > "$REPORT_FILE"

echo ""
echo "Report: $REPORT_FILE"

exit 0
