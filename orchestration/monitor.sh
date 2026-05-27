#!/bin/bash

set -euo pipefail

source orchestration/utils.sh

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')
MEMORY=$(free -m | awk '/Mem:/ {print $3}')
DISK=$(df -h / | awk 'NR==2 {print $5}')

log_info "CPU Usage: $CPU"
log_info "Memory Usage: ${MEMORY}MB"
log_info "Disk Usage: $DISK"