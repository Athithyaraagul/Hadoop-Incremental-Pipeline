#!/bin/bash

LOG_DATE=$(date +%F_%H-%M-%S)
LOG_FILE="/home/athithyaraagul05/hive_log_$LOG_DATE.log"

echo "[$(date)] Starting Hive job..." >> "$LOG_FILE"

hive -f /home/athithyaraagul05/hive_delta.hql >> "$LOG_FILE" 2>&1

echo "[$(date)] Hive job finished." >> "$LOG_FILE"
