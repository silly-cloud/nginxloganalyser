#!/bin/bash

################################################################################
# Nginx Log Analyzer - Simple & Complete Solution
# Usage: ./log-analyzer.sh <log-file>
################################################################################

if [ $# -eq 0 ]; then
    echo "Usage: $0 <log-file>"
    echo "Example: $0 access.log"
    exit 1
fi

LOG_FILE="$1"

if [ ! -f "$LOG_FILE" ]; then
    echo "Error: File '$LOG_FILE' not found"
    exit 1
fi

echo "📊 Nginx Log Analysis Report"
echo "============================"
echo ""

# 1. Top 5 IP Addresses
echo "Top 5 IP Addresses with Most Requests:"
awk '{print $1}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -5 | awk '{printf "%s - %d requests\n", $2, $1}'

echo ""

# 2. Top 5 Requested Paths
echo "Top 5 Most Requested Paths:"
awk -F'"' '{print $2}' "$LOG_FILE" | awk '{print $2}' | sort | uniq -c | sort -rn | head -5 | awk '{printf "%s - %d requests\n", $2, $1}'

echo ""

# 3. Top 5 Status Codes
echo "Top 5 Response Status Codes:"
awk '{print $9}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -5 | awk '{printf "%s - %d requests\n", $2, $1}'

echo ""

# 4. Top 5 User Agents
echo "Top 5 User Agents:"
awk -F'"' '{print $(NF-1)}' "$LOG_FILE" | sort | uniq -c | sort -rn | head -5 | awk '{printf "%s - %d requests\n", $2, $1}'

echo ""
echo "============================"
echo "Total requests: $(wc -l < "$LOG_FILE")"
