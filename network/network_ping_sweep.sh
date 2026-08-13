#!/bin/bash
# ==============================================================================
# Script Name: network_ping_sweep.sh
# Description: Performs an ICMP ping sweep across a /24 subnet to discover
#              active network hosts for L2 infrastructure troubleshooting.
# Author: Marcos Vasconcellos de Andrade
# ==============================================================================

# Input subnet prefix check (e.g., 192.168.1)
SUBNET_PREFIX=$1

if [ -z "$SUBNET_PREFIX" ]; then
    echo "Usage: $0 <Subnet Prefix (e.g., 192.168.1)>"
    echo "Example: $0 192.168.1"
    exit 1
fi

echo "=========================================="
echo " Starting Ping Sweep on ${SUBNET_PREFIX}.0/24"
echo "=========================================="

ACTIVE_HOSTS=0

# Iterate through host IDs from 1 to 254
for host in $(seq 1 254); do
    IP="${SUBNET_PREFIX}.${host}"
    
    # Ping 1 packet with 1 second timeout
    ping -c 1 -W 1 "$IP" > /dev/null 2>&1
    
    if [ $? -eq 0 ]; then
        echo "[+] Host ACTIVE: $IP"
        ((ACTIVE_HOSTS++))
    fi
done

echo "=========================================="
echo " Scan Complete. Total Active Hosts: $ACTIVE_HOSTS"
echo "=========================================="