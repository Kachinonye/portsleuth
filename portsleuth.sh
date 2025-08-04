#!/bin/bash

# PortSleuth - Port Scanner & Suspicious Service Notifier
# Author: Kachinonye
# Date: $(date +%Y-%m-%d)
# Description: Scans for open ports and flags unexpected ones.

# Define log directory and date
LOG_DIR="$HOME/portsleuth/logs"
LOG_FILE="$LOG_DIR/portscan_$(date +%F).log"

# Define known/safe ports (you can customize this list)
SAFE_PORTS=(22 80 443 53)

# Create log directory if it doesn't exist
mkdir -p "$LOG_DIR"

echo "🔍 PortSleuth Scan Started: $(date)" | tee "$LOG_FILE"
echo "Scanning for open ports..." | tee -a "$LOG_FILE"

# Use ss to list listening TCP and UDP ports
ss -tuln | awk 'NR>1 {print $5}' | cut -d':' -f2 | sort -n | uniq | while read port; do
    if [[ " ${SAFE_PORTS[@]} " =~ " ${port} " ]]; then
        echo "✅ Safe port open: $port" | tee -a "$LOG_FILE"
    elif [[ -n "$port" ]]; then
        echo "⚠️ Suspicious port detected: $port" | tee -a "$LOG_FILE"
    fi
done

echo "📄 Log saved to: $LOG_FILE" | tee -a "$LOG_FILE"

# Cleanup logs older than 7 days
find "$LOG_DIR" -type f -name "portscan_*.log" -mtime +7 -exec rm {} \;

