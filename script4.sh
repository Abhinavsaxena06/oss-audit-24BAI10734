#!/bin/bash
# Script 4: Log File Analyzer
# Author: Abhinav | Course: Open Source Software
# Purpose: Reads a log file line by line, counts keyword
#          matches, and prints a summary with the last 5 matches

# -----------------------------------------------
# SECTION 1: Since JDoodle has no real log files,
# we CREATE a sample log file first to analyze
# This simulates what /var/log/syslog looks like
# -----------------------------------------------

LOGFILE="git_audit.log"   # Name of our sample log file
KEYWORD=${1:-"error"}     # Default keyword is 'error'
                          # $1 = first argument passed to script
                          # ${1:-"error"} = use 'error' if no argument given

# Write sample log entries into the file using echo and >
# > creates/overwrites the file, >> appends to it
echo "Creating sample log file: $LOGFILE"
echo ""

cat > "$LOGFILE" << 'EOF'
2026-03-01 10:01:22 INFO  Git repository initialized successfully
2026-03-01 10:02:11 INFO  User abhinav committed 3 files
2026-03-01 10:03:45 ERROR Remote connection timed out
2026-03-01 10:04:10 INFO  Retrying push to origin
2026-03-01 10:05:33 WARNING Branch 'main' is behind by 2 commits
2026-03-01 10:06:01 ERROR Authentication failed for user abhinav
2026-03-01 10:07:19 INFO  SSH key loaded successfully
2026-03-01 10:08:44 INFO  Pull request merged by maintainer
2026-03-01 10:09:55 ERROR Merge conflict detected in README.md
2026-03-01 10:10:30 INFO  Conflict resolved manually
2026-03-01 10:11:12 WARNING Commit message too short — please be descriptive
2026-03-01 10:12:00 INFO  Tag v1.0.0 created successfully
2026-03-01 10:13:45 ERROR Push rejected — remote has protected branch rules
2026-03-01 10:14:22 INFO  Force push disabled on main branch
2026-03-01 10:15:09 WARNING Large file detected — consider using Git LFS
2026-03-01 10:16:33 INFO  Open source audit script running
2026-03-01 10:17:01 ERROR GPG key not found for signed commits
2026-03-01 10:18:45 INFO  Git config updated successfully
2026-03-01 10:19:30 INFO  Repository cloned from GitHub
2026-03-01 10:20:11 INFO  All checks passed — build successful
EOF

# -----------------------------------------------
# SECTION 2: Validate the log file exists and is not empty
# -f checks if file exists
# -s checks if file is non-empty
# -----------------------------------------------
echo "=================================================="
echo "       LOG FILE ANALYZER"
echo "       Open Source Audit — Git Project"
echo "=================================================="
echo ""

if [ ! -f "$LOGFILE" ]; then
    echo "  ERROR: Log file '$LOGFILE' not found."
    exit 1   # Exit the script with error code 1
fi

if [ ! -s "$LOGFILE" ]; then
    echo "  WARNING: Log file '$LOGFILE' is empty."
    exit 1
fi

echo "  Log file      : $LOGFILE"
echo "  Keyword       : $KEYWORD"
echo ""

# -----------------------------------------------
# SECTION 3: Count total lines in the log file
# wc -l counts the number of lines
# -----------------------------------------------
TOTAL_LINES=$(wc -l < "$LOGFILE")
echo "  Total lines   : $TOTAL_LINES"

# -----------------------------------------------
# SECTION 4: while read loop — go through file line by line
# This is the core of the script
# IFS= preserves leading/trailing whitespace in each line
# -r flag prevents backslash interpretation
# -----------------------------------------------
COUNT=0          # Counter variable starts at zero
ERROR_COUNT=0    # Separate counter for ERROR lines
WARN_COUNT=0     # Separate counter for WARNING lines

while IFS= read -r LINE; do

    # if-then inside the loop — check each line for the keyword
    # grep -iq = case insensitive (-i) and quiet mode (-q)
    # quiet mode means grep returns true/false without printing
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment counter using arithmetic
    fi

    # Also count ERROR and WARNING separately
    if echo "$LINE" | grep -iq "ERROR"; then
        ERROR_COUNT=$((ERROR_COUNT + 1))
    fi

    if echo "$LINE" | grep -iq "WARNING"; then
        WARN_COUNT=$((WARN_COUNT + 1))
    fi

done < "$LOGFILE"   # Feed the log file into the while loop

# -----------------------------------------------
# SECTION 5: Print the summary report
# -----------------------------------------------
echo ""
echo "--------------------------------------------------"
echo "  SUMMARY REPORT"
echo "--------------------------------------------------"
echo "  Keyword '$KEYWORD' found   : $COUNT time(s)"
echo "  Total ERROR lines          : $ERROR_COUNT"
echo "  Total WARNING lines        : $WARN_COUNT"
echo ""

# Calculate percentage of errors out of total lines
# bash only does integer math, so multiply by 100 first
if [ "$TOTAL_LINES" -gt 0 ]; then
    ERROR_PCT=$(( (ERROR_COUNT * 100) / TOTAL_LINES ))
    echo "  Error rate                 : $ERROR_PCT%"
fi

# -----------------------------------------------
# SECTION 6: Print last 5 lines matching the keyword
# grep -i = case insensitive search
# tail -5 = show only the last 5 matching lines
# -----------------------------------------------
echo ""
echo "--------------------------------------------------"
echo "  LAST 5 LINES MATCHING '$KEYWORD'"
echo "--------------------------------------------------"
echo ""

MATCHES=$(grep -i "$KEYWORD" "$LOGFILE")

if [ -z "$MATCHES" ]; then
    # -z checks if the string is empty
    echo "  No matches found for '$KEYWORD'."
else
    echo "$MATCHES" | tail -5 | while IFS= read -r MATCH; do
        echo "  >> $MATCH"
    done
fi

echo ""
echo "=================================================="
echo "  Log analysis complete."
echo "  In a real Linux system, you would analyze:"
echo "  /var/log/syslog, /var/log/auth.log, or"
echo "  the Git server logs for push/pull activity."
echo "=================================================="

# -----------------------------------------------
# SECTION 7: Clean up the temporary log file
# -----------------------------------------------
rm "$LOGFILE"
echo ""
echo "  Temporary log file removed."