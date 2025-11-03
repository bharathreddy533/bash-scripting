
## 📘 Project Overview
The **System Health Check Script (`healthcheck.sh`)** is a Bash script that monitors key system metrics like uptime, CPU load, memory and disk usage, and service status.  
It generates a full system report and saves it into a log file named **`healthlog.txt`** with a timestamp.

This script is useful for **system administrators**, **DevOps engineers**, or anyone who wants to perform periodic health checks on their system.

---

## 🚀 Features

✅ Displays current **date and time**  
✅ Shows **system uptime**  
✅ Reports **CPU load** (from `uptime`)  
✅ Displays **memory usage** (`free -m`)  
✅ Lists **disk usage** (`df -h`)  
✅ Shows **top 5 memory-consuming processes**  
✅ Checks if certain **services** (like `nginx` and `ssh`) are running  
✅ Logs all information into **`healthlog.txt`**

---

## 📂 Project Structure

SystemHealthCheck/
│
├── healthcheck.sh # Main Bash script
├── healthlog.txt # Output log file (auto-generated)
└── README.md # Project documentation

bash
Copy code

---

## ⚙️ Prerequisites

Before running the script, make sure your system has:

- **Bash shell** (Linux, macOS, or WSL)
- Common system commands:
  - `uptime`
  - `free`
  - `df`
  - `ps`
  - `awk`
  - `systemctl` (for checking service status)

---

## 🧑‍💻 How to Run the Project in VS Code

### **1. Create and Save the Script**
Make sure you have this script in your workspace as `healthcheck.sh`:

```bash
#!/bin/bash

# healthcheck.sh - System Health Check Script

LOG_FILE="healthlog.txt"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

{
    echo "==============================="
    echo " System Health Report - $TIMESTAMP"
    echo "==============================="

    echo "Date and Time: $(date)"
    echo

    echo "Uptime:"
    uptime
    echo

    echo "CPU Load (from uptime):"
    uptime | awk -F'load average:' '{ print $2 }'
    echo

    echo "Memory Usage (MB):"
    free -m
    echo

    echo "Disk Usage:"
    df -h
    echo

    echo "Top 5 Memory-Consuming Processes:"
    ps aux --sort=-%mem | head -n 6
    echo

    echo "Service Status:"
    for service in nginx ssh; do
        if systemctl is-active --quiet $service; then
            echo "$service: RUNNING"
        else
            echo "$service: NOT RUNNING"
        fi
    done

    echo "==============================="
    echo
} >> "$LOG_FILE"

echo "✅ Health check completed. Log saved to $LOG_FILE"
2. Make the Script Executable
Open the terminal in VS Code (Ctrl + ~) and run:

bash
Copy code
chmod +x healthcheck.sh
3. Run the Script
bash
Copy code
./healthcheck.sh
✅ Output:

pgsql
Copy code
✅ Health check completed. Log saved to healthlog.txt
4. View the Log File
You’ll find healthlog.txt in the same folder.
To view it in VS Code:

Click it in the Explorer panel, or

Run in terminal:

bash
Copy code
cat healthlog.txt
📊 Sample healthlog.txt Output
yaml
Copy code
===============================
 System Health Report - 2025-11-03 11:20:42
===============================
Date and Time: Mon Nov  3 11:20:42 IST 2025

Uptime:
 11:20:42 up 2 days,  4:17,  2 users,  load average: 0.15, 0.09, 0.08

CPU Load (from uptime):
 0.15, 0.09, 0.08

Memory Usage (MB):
              total        used        free      shared  buff/cache   available
Mem:           7972        2314        1228         210        4430        5196
Swap:          2047           0        2047

Disk Usage:
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        50G   28G   20G  59% /
tmpfs           3.9G  2.0M  3.9G   1% /dev/shm
/dev/sdb1       100G   70G   30G  70% /data

Top 5 Memory-Consuming Processes:
USER       PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root      1123  5.1 10.2 300000 82000 ?        Ssl  09:11   2:10 /usr/bin/python3 myapp.py
mysql     1048  3.2  7.8 450000 62000 ?        Ssl  08:59   3:40 /usr/sbin/mysqld
www-data  1315  1.5  5.2 210000 41000 ?        S    10:00   0:50 nginx: worker process
root      1001  0.8  4.0 180000 32000 ?        Ss   08:40   0:20 /usr/bin/sshd -D
user      1412  0.5  3.2 150000 25000 pts/0    Ss   10:30   0:10 bash

Service Status:
nginx: RUNNING
ssh: RUNNING
===============================
🧠 Concepts Learned
Shell scripting fundamentals

System monitoring commands (uptime, free, df, ps)

Logging and redirection (>>)

Using systemctl for checking service states

Automating system diagnostics

🧰 Future Enhancements
Automatically create a new log file with timestamps

Send email notifications or upload logs

Generate reports in HTML or CSV format

Schedule periodic checks using cron

👨‍💻 Author
Bharath Reddy
🗓️ November 2025
💡 Project: System Health Check Script using Bash