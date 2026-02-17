

#!/bin/bash

echo "=========================="
echo "  SERVER HEALTH CHECK     "
echo "=========================="


echo "1. CPU Load:"
uptime
echo ""

echo "2. Memory Usage: "
free -h
echo ""


# Spicing up this to send out alert 
echo "3. Disk Usage: "
CURRENT_USAGE=$(df --output=pcent / | grep -v 'Use%' | tr -dc '0-9')

# 2. The logic 
if [ $CURRENT_USAGE -ge 75 ]; then
	echo "CRITICAL WARNING: DIsk Space is extremely low ($CURRENT_USAGE%)!"
else
	echo "Status: Healthy. Disk usage is at $CURRENT_USAGE%."
fi

echo ""

echo "4. Checking Services: "
# List of services to check
SERVICES=("ssh" "cron" "syslog")

# The services loop
for SERVICE in "${SERVICES[@]}"
do 
	# Check if active
	if systemctl is-active --quiet "$SERVICE"; then
		echo "[ OK } $SERVICE is running."
	else
	 	echo " [ FAIL ] $SERVICE is NOT running!"
	fi

done
echo "======================="
