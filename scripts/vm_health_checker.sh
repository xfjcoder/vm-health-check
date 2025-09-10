#!/bin/bash

# Thresholds
CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80

# Function to get system stats
get_cpu_usage() {
    top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1
}

get_mem_usage() {
    free | grep Mem | awk '{print $3/$2 * 100.0}' | cut -d. -f1
}

get_disk_usage() {
    df / | tail -1 | awk '{print $5}' | sed 's/%//'
}

# Gather stats
CPU=$(get_cpu_usage)
MEM=$(get_mem_usage)
DISK=$(get_disk_usage)

# Function to check status
check_status() {
    local usage=$1
    local threshold=$2
    if [ "$usage" -ge "$threshold" ]; then
        if [ "$usage" -ge 95 ]; then
            echo "Critical"
        else
            echo "Warning"
        fi
    else
        echo "OK"
    fi
}

CPU_STATUS=$(check_status $CPU $CPU_THRESHOLD)
MEM_STATUS=$(check_status $MEM $MEM_THRESHOLD)
DISK_STATUS=$(check_status $DISK $DISK_THRESHOLD)

# Report
if [ "$1" == "explain" ]; then
    echo "===== VM Health Report ====="
    echo "CPU Usage: $CPU% ($CPU_STATUS)"
    if [ "$CPU_STATUS" != "OK" ]; then
        echo "  - High CPU usage may slow applications."
    fi

    echo "Memory Usage: $MEM% ($MEM_STATUS)"
    if [ "$MEM_STATUS" != "OK" ]; then
        echo "  - Memory pressure could cause swapping or crashes."
    fi

    echo "Disk Usage: $DISK% ($DISK_STATUS)"
    if [ "$DISK_STATUS" != "OK" ]; then
        echo "  - Low disk space may prevent logs or apps from writing data."
    fi
    echo "============================"
else
    echo "CPU: $CPU% [$CPU_STATUS], MEM: $MEM% [$MEM_STATUS], DISK: $DISK% [$DISK_STATUS]"
fi

