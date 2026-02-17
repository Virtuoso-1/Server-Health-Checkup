# Title: Server-Health-Checkup

# 1. Project Overview  
This project is a Bash script designed to check the health status of a server

The script:
- Checks the CPU load.
- Check the Memory usage.
- Check for active services.
- Check for the Disk usage. 

# 2. Problem Statement
Servers and computer systems stays up round the clock to provide services to the clients whenever they need them. It is expedient that the health of these servers are regurlary checked up to ensure availabilty. Without proper health checkup, this may lead to:

- System crashes 
- Reduced system performance

# 3. Solution Approach 
To solve this problem, the script:
- Use the `uptime` to get CPU load
- Use the `free -h` to get the memory usage.
- Use `grep` to chain commands.
- Use `if` and `for loop` logic to determine actions.

# 4. Script Breakdown
`#!/bin/bash` <--- # This tells the Linux kernel to use Bash intepreter to execute the script.

#### A. Echo some measages at the beginning og the script.
```
echo "==========================" 
echo "  SERVER HEALTH CHECK     "  
echo "=========================="
```

#### B. Check the CPU Load
```
echo "1. CPU Load:"
uptime
echo ""
```

The `uptime` command to check for the number of hours the server has been active. 

#### C. Check the Memory usage of the Server.  
```
echo "2. Memory Usage: "
free -h  
echo ""
```

The `free -h` command check for the total, used, shared and available memory of the server. 

#### D. Check the Disk usage of the server 
```
echo "3. Disk Usage: "  
CURRENT_USAGE=$(df --output=pcent / | grep -v 'Use%' | tr -dc '0-9')
```

`df --output=pcent /` command display the percentage of disk usage. 
`grep -v 'Use%` filters out the headers containing 'Use%', leaving only the numeric percentage.
`tr -dc '0-9'` removes all character except digits (0-9)

#2. The logic 
```
if [ $CURRENT_USAGE -ge 75 ]; then
        echo "CRITICAL WARNING: DIsk Space is extremely low ($CURRENT_USAGE%)!"
else
        echo "Status: Healthy. Disk usage is at $CURRENT_USAGE%."
fi

echo ""
```

The `if` statement above gives alert when the disk usage pass the specified limit.

#### E. Check for Active Services
#List of services to check
`SERVICES=("ssh" "cron" "syslog")`  

#The services loop
```
for SERVICE in "${SERVICES[@]}"
do   
        # Check if active`  
        if systemctl is-active --quiet "$SERVICE"; then  
                echo "[ OK } $SERVICE is running."  
        else  
                echo " [ FAIL ] $SERVICE is NOT running!"  
        fi 
done   
echo "======================="
``` 

The loop above iterates over the element in the service list, check if the services are active, then echo corresponding messages based on their status.  


# 5. How to Run
Grant the script execute permission:
`chmod +x health_check.sh`
Then, run the script:
`./health_check.sh`

# 6. Automate with Cron

Automation is needed as we need to be informed about the health status of the server periodically to effectively mitigate against potential risks and prevent disaters before they happen. 

- Edit the crontab with `crontab -e`
- paste this at the end ` 0 */3 * * * /path/to/the/script >> /path/to/the/log`

The Cronjob automate the script and ensures we get the health status of the server every 3 hours. It also append the result of the each operation to a log file. 


# 7. Sample Output 
```
==========================
  SERVER HEALTH CHECK
==========================
1. CPU Load:
 10:29:18 up 0 min,  1 user,  load average: 0.84, 0.24, 0.08

2. Memory Usage:
               total        used        free      shared  buff/cache   available
Mem:           3.8Gi       576Mi       3.0Gi       3.7Mi       453Mi       3.2Gi
Swap:          1.0Gi          0B       1.0Gi

3. Disk Usage:
Status: Healthy. Disk usage is at 1%.

4. Checking Services:
 [ FAIL ] ssh is NOT running!
[ OK } cron is running.
[ OK } syslog is running.
=======================
```

# 8. Lessons Learned 
- How to use `grep` command to filter.
- How to check for the activeness of services quitely.
- How to use `tr -dc` command to delete characters that are not specified.


# 9. Future Improvement 
- Add more services for the script to check.
- Update the script for more critical function checcks.





















































 
