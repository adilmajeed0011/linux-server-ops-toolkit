#!/bin/bash
# server_report.sh - quick server status report

HOST=$(hostname)

echo "=== Server report: $HOST ==="
echo "--- Uptime ---"
uptime
echo "--- Memory ---"
free -h
echo "--- Disk (/) ---"
df -h /
echo "--- nginx ---"
systemctl is-active nginx
