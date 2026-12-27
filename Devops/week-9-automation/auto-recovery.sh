#!/bin/bash

SERVICE="nginx"
LOG_FILE="recovery.log"

echo "Checking NGINX service..."

if systemctl is-active --quiet "$SERVICE"; then

echo "NGINX is running sucessfully."
echo "$(date) -NGINX is already running - HEALTHY" >> "$LOG_FILE"

else
echo "NGINX is stopped!"
echo "Attempting to start NGINX..."

sudo systemctl start "$SERVICE"

sleep 2
 if systemctl is-active --quiet "$SERVICE"; then
 echo "NGINX recovered successfully."
 echo "$(date) - NGINX recovery successful - SUCCESS" >> "LOG_FILE"
 else
 echo "ALERT: NGINX recovery failed!"
 echo "$(date) - NGINX recovery failed - FAILED" >> "$LOG_FILE"
 echo "last 10 service journal entries:"
 sudo journalctl -u "$SERVICE" -n 10 --no-pager

 fi
 fi
 
