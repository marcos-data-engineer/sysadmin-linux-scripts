#!/bin/bash
# Description: Checks status of critical services (e.g., sshd) and reports uptime.
# Author: Marcos Vasconcellos de Andrade

SERVICE="sshd"

if systemctl is-active --quiet "$SERVICE"; then
    echo "OK: Service '$SERVICE' is running normally."
else
    echo "ALERT: Service '$SERVICE' is DOWN! Attempting restart..."
    # sudo systemctl start "$SERVICE"
fi