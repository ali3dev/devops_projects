#!/bin/bash

echo "===== SERVER PERFORMANCE STATS ====="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo ""

# CPU Usage
echo "----- CPU Usage -----"
cpu_idle=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/")
cpu_usage=$(awk "BEGIN {printf \"%.2f\", 100 - $cpu_idle}")
echo "Total CPU Usage: $cpu_usage%"
echo ""

# Memory Usage
echo "----- Memory Usage -----"
mem_total=$(free -m | awk '/Mem:/ {print $2}')
mem_used=$(free -m | awk '/Mem:/ {print $3}')
mem_free=$(free -m | awk '/Mem:/ {print $4}')
mem_usage=$(awk "BEGIN {printf \"%.2f\", ($mem_used/$mem_total)*100}")

echo "Total Memory: ${mem_total}MB"
echo "Used Memory: ${mem_used}MB"
echo "Free Memory: ${mem_free}MB"
echo "Memory Usage: ${mem_usage}%"

if (( $(echo "$mem_usage > 80" | bc -l) )); then
    echo "WARNING: Memory usage is high!"
fi
echo ""

# Disk Usage
echo "----- Disk Usage -----"
disk_total=$(df -h / | awk 'NR==2 {print $2}')
disk_used=$(df -h / | awk 'NR==2 {print $3}')
disk_free=$(df -h / | awk 'NR==2 {print $4}')
disk_usage=$(df -h / | awk 'NR==2 {print $5}')

echo "Total Disk: $disk_total"
echo "Used Disk: $disk_used"
echo "Free Disk: $disk_free"
echo "Disk Usage: $disk_usage"

if [ "${disk_usage%\%}" -gt 80 ]; then
    echo "WARNING: Disk usage is high!"
fi
echo ""

# Top 5 CPU Processes
echo "----- Top 5 Processes by CPU Usage -----"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6
echo ""

# Top 5 Memory Processes
echo "----- Top 5 Processes by Memory Usage -----"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6
echo ""

# OS Info
echo "----- OS Info -----"
os_version=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')
echo "OS Version: $os_version"
echo ""

# Uptime
echo "----- Uptime -----"
uptime_info=$(uptime -p)
echo "Uptime: $uptime_info"
echo ""

# Load Average
echo "----- Load Average -----"
load_avg=$(uptime | awk -F'load average:' '{print $2}')
echo "Load Average:$load_avg"
echo ""

# Logged In Users
echo "----- Logged In Users -----"
logged_users=$(who | wc -l)
echo "Logged In Users: $logged_users"
echo ""
