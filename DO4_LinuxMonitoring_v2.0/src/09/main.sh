#!/bin/bash

METRICS_DIR="$HOME/metrics"
METRICS_FILE="$METRICS_DIR/metrics.html"

mkdir -p "$METRICS_DIR"

while true; do
  CPU=$(awk '{print $1}' /proc/loadavg)

  MEM_TOTAL=$(free | grep Mem | awk '{print $2}')
  MEM_USED=$(free | grep Mem | awk '{print $3}')
  MEM_PERCENT=$(echo "scale=3; ($MEM_USED / $MEM_TOTAL) * 100" | bc)

  DISK_PERCENT=$(df / | grep / | awk '{print $3}')

  cat > $METRICS_FILE <<EOF
# HELP system_cpu_load Average CPU load over 1 minute
# TYPE system_cpu_load gauge
system_cpu_load $CPU

# HELP system_memory_used_percent Memory usage percentage
# TYPE system_memory_used_percent gauge
system_memory_used_percent $MEM_PERCENT

# HELP system_disk_used_percent Root disk usage percentage
# TYPE system_disk_used_percent gauge
system_disk_used_percent $DISK_PERCENT
EOF

  sleep 3
done
