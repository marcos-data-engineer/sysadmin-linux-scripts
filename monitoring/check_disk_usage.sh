#!/bin/bash
# Description: Checks disk usage on root partition and warns if above threshold.
# Author: Marcos Vasconcellos de Andrade

THRESHOLD=80
CURRENT_USAGE=$(df / | grep / | awk '{ print $5 }' | sed 's/%//')

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Checking Disk Usage..."

if [ "$CURRENT_USAGE" -gt "$THRESHOLD" ]; then
    echo "WARNING: Disk space usage on / is critically high: ${CURRENT_USAGE}%"
else
    echo "OK: Disk space usage is normal: ${CURRENT_USAGE}%"
fi