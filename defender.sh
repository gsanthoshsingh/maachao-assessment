#!/bin/bash

LOG_FILE="/var/log/nginx/error.log"
THRESHOLD=3

grep "limiting requests" "$LOG_FILE" | \
grep -oP 'client: \K[\d.]+' | \
sort | \
uniq -c | \
while read COUNT IP; do
    if [ "$COUNT" -gt "$THRESHOLD" ]; then
        if ! sudo ufw status | grep -q "DENY.*$IP"; then
            echo "$(date): Banning IP $IP after $COUNT 429 triggers" >> /var/log/defender.log
            sudo ufw deny from "$IP" to any
        fi
    fi
done
