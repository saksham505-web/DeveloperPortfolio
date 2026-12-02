#!/bin/bash
# Author: Saksham Khandelwal
# Prints a short system information report.

NAME="Saksham Khandelwal"
ROLL_NO="ADD-YOUR-ROLL-NUMBER"

echo "=============================================="
echo "Name    : $NAME"
echo "Roll No : $ROLL_NO"
echo "Date    : $(date)"
echo "=============================================="

echo
echo "[CPU]"
echo "Model        : $(lscpu | awk -F: '/^Model name/ {gsub(/^[ \t]+/, "", $2); print $2}')"
echo "Logical CPUs : $(nproc)"
echo "Cores/socket : $(lscpu | awk -F: '/^Core\(s\) per socket/ {gsub(/[ \t]/, "", $2); print $2}')"

echo
echo "[MEMORY]"
free -h | awk '/^Mem:/ {print "Total : " $2; print "Used  : " $3}'

echo
echo "[TOP 3 PROCESSES BY CPU]"
printf "%-8s %-10s %-6s %s\n" PID USER CPU% COMMAND
ps -eo pid,user,%cpu,comm --no-headers | sort -k3 -nr | head -3 |
    awk '{printf "%-8s %-10s %-6s %s\n", $1, $2, $3, $4}'

echo
echo "Report generated successfully."
