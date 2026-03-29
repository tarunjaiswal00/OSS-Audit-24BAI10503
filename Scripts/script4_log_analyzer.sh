#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: Tarun Jaiswal | Roll: 24BAI10503
# Course: Open Source Software
# Software Audited: Python
# Description: Reads a log file line by line, counts keyword
#              occurrences, and prints the last 5 matches.
#              Accepts log file path and keyword as arguments.
# Usage: ./script4_log_analyzer.sh /var/log/syslog ERROR
#        ./script4_log_analyzer.sh /var/log/messages WARNING
# ============================================================

# --- Accept command-line arguments ---
LOGFILE=$1                    # First argument: path to log file
KEYWORD=${2:-"error"}         # Second argument: keyword to search (default: "error")
COUNT=0                       # Counter for matching lines

echo "=============================================="
echo "  Log File Analyzer"
echo "=============================================="
echo ""

# --- Validate that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Check if the log file actually exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "  [ERROR] File not found: $LOGFILE"
    echo ""

    # --- Retry loop: suggest alternative log files if the given one is missing ---
    # This demonstrates a do-while style pattern using a while loop with a counter
    RETRY=0
    MAX_RETRIES=3
    ALTERNATIVES=("/var/log/syslog" "/var/log/messages" "/var/log/kern.log")

    echo "  Searching for alternative log files..."
    echo ""

    while [ $RETRY -lt $MAX_RETRIES ]; do
        ALT_FILE="${ALTERNATIVES[$RETRY]}"   # Pick next alternative

        if [ -f "$ALT_FILE" ]; then
            echo "  [FOUND] Alternative log file: $ALT_FILE"
            LOGFILE=$ALT_FILE   # Switch to the alternative
            break               # Stop retrying once we find a valid file
        else
            echo "  [NOT FOUND] $ALT_FILE"
        fi

        RETRY=$((RETRY + 1))  # Increment retry counter
    done

    # If still no valid file found after all retries, exit
    if [ ! -f "$LOGFILE" ]; then
        echo ""
        echo "  No valid log file found after $MAX_RETRIES attempts. Exiting."
        exit 1
    fi
fi

# --- Check if the file is empty ---
if [ ! -s "$LOGFILE" ]; then
    echo "  [WARNING] Log file exists but is empty: $LOGFILE"
    exit 0
fi

echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD'"
echo ""

# --- Read the log file line by line using a while-read loop ---
while IFS= read -r LINE; do
    # Check each line for the keyword (case-insensitive using -i flag)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment counter if keyword found
    fi
done < "$LOGFILE"

# --- Print the keyword match count ---
echo "  Result: '$KEYWORD' found $COUNT time(s) in $LOGFILE"
echo ""

# --- Print the last 5 lines that contain the keyword ---
echo "  Last 5 matching lines:"
echo "  ----------------------"
grep -i "$KEYWORD" "$LOGFILE" | tail -5 | while IFS= read -r MATCH; do
    echo "  >> $MATCH"
done

echo ""
echo "=============================================="
echo "  Analysis complete."
echo "=============================================="
