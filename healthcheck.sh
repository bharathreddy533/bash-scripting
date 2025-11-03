#!/bin/bash

# healthcheck.sh - System Health Check Script
# Logs system status information to healthlog.txt

LOGFILE="healthlog.txt"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

{
echo "==========================================="
echo "System Health Check - $TIMESTAMP"
echo "==========================================="

# System date and time
echo -e "\n[Date and Time]"
date

# Uptime
echo -e "\n[Uptime]"
uptime

# CPU Load
echo -e "\n[CPU Load]"
uptime | awk -F'load average:' '{ print $2 }'

# Memory usage
echo -e "\n[Memory Usage (MB)]"
free -m

# Disk usage
echo -e "\n[Disk Usage]"
df -h

# Top 5 memory-consuming processes
echo -e "\n[Top 5 Memory-Consuming Processes]"
ps aux --sort=-%mem | head -n 6

# Check if specific services are running
echo -e "\n[Service Status]"
for service in nginx ssh; do
    if systemctl is-active --quiet $service; then
        echo "$service: RUNNING"
    else
        echo "$service: NOT RUNNING"
    fi
done

echo -e "\n-------------------------------------------"
echo ""

} >> "$LOGFILE"
