#!/bin/bash

echo "===== SYSTEM INFORMATION ====="

# Hostname
echo "Hostname: $(hostname)"

# Operating System
echo "Operating System:"
cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"'

# Uptime
echo "System Uptime:"
uptime -p

# Kernel Version
echo "Kernel Version:"
uname -r

echo ""
echo "===== CPU INFORMATION ====="
lscpu | grep -E "Model name|CPU\(s\)|Architecture"

echo ""
echo "===== MEMORY INFORMATION ====="
free -h

echo ""
echo "===== NETWORK INFORMATION ====="
ip -brief address

echo ""
echo "Detailed Network Info:"
ip link

echo ""
echo "===== FILESYSTEM USAGE ====="
df -hT

echo ""
echo "===== LAST 5 ERROR LOG ENTRIES ====="

# Try common log locations
LOGFILE=""

if [ -f /var/log/syslog ]; then
    LOGFILE="/var/log/syslog"
elif [ -f /var/log/messages ]; then
    LOGFILE="/var/log/messages"
else
    echo "No standard system log file found."
fi

if [ -n "$LOGFILE" ]; then
    grep -i "error" "$LOGFILE" | tail -n 5
fi
