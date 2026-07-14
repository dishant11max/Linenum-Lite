#!/bin/bash
# ================= Colors =================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'
START_TIME=$(date +%s)

clear



clear

echo -e "${BLUE}"
echo "============================================================"
echo "               Linux-Recon-Tool v1.0"
echo "------------------------------------------------------------"
echo " Lightweight Linux Enumeration Script"
echo
echo " Author  : Dishant (dishant11max)"
echo " Version : 1.0"
echo "============================================================"
echo -e "${NC}"

# Function to print section headers
print_header() {
    echo
    echo "==================================="
    echo "$1"
    echo "==================================="
}

# Function to display a section
show_info() {

    echo
    echo -e "${CYAN}============================================================${NC}"
    echo -e "${GREEN}[+] $1${NC}"
    echo -e "${CYAN}============================================================${NC}"

    output=$(eval "$2")

    if [ -z "$output" ]; then
        echo -e "${YELLOW}No results found.${NC}"
    else
        echo "$output"
    fi
}
print_section() {

    echo
    echo -e "${BOLD}${BLUE}"
    echo "============================================================"
    echo " $1"
    echo "============================================================"
    echo -e "${NC}"
}

clear

SUID_COUNT=0
CAP_COUNT=0
ENV_COUNT=0
SSH_COUNT=0

echo "==================================="
echo "     Linux Enumeration Tool"
echo "==================================="


print_section "SYSTEM INFORMATION"

show_info "Current User" "whoami"

show_info "Hostname" "hostname"

show_info "Current Directory" "pwd"

show_info "Kernel Version" "uname -r"

show_info "Architecture"  "uname -m"

show_info "Operating System" "grep PRETTY_NAME /etc/os-release | cut -d= -f2"

show_info "System Uptime" "uptime"

show_info "CPU Information" "lscpu | grep 'Model name'"

show_info "Memory Information" "free -h"

show_info "Disk Usage" "df -h"

print_section "USER ENUMERATION"

show_info "Current User Groups" "groups"

show_info "Logged In Users" "who"

show_info "System Users" "cut -d: -f1 /etc/passwd"

show_info "SUDO Privileges" "sudo -l 2>/dev/null"

show_info "SUDOERS Directory" "ls -la /etc/sudoers.d 2>/dev/null"

print_section "NETWORK ENUMERATION"

show_info "IPv4 Address" "ip a | grep '^ *inet' | grep -v '127.0.0.1' | awk '{print \$2}' | cut -d'/' -f1"

show_info "Routing Table" "ip route"

show_info "DNS Servers" "grep '^nameserver' /etc/resolv.conf"

show_info "Listening TCP/UDP Ports" "ss -tulpn 2>/dev/null"

show_info "Established Connections" "ss -tunap 2>/dev/null"

print_section "PRIVILEGE ESCALATION"

SUID_COUNT=$(find / -perm -4000 2>/dev/null | wc -l)

show_info "SUID Files" "find / -perm -4000 2>/dev/null"

show_info "SGID Files" "find / -perm -2000 2>/dev/null"

CAP_COUNT=$(getcap -r / 2>/dev/null | wc -l)

show_info "Linux Capabilities" "getcap -r / 2>/dev/null"

show_info "World Writable Files" "find / -type f -perm -0002 2>/dev/null"

show_info "World Writable Directories" "find / -type d -perm -0002 2>/dev/null"

show_info "PATH Variable" "echo \$PATH | tr ':' '\n'"

show_info "Current User Cron Jobs" "crontab -l 2>/dev/null"

show_info "System Crontab" "cat /etc/crontab 2>/dev/null"

show_info "Cron Directories" "ls -la /etc/cron* 2>/dev/null"

show_info "Cron Service" "systemctl is-active cron 2>/dev/null || systemctl is-active crond 2>/dev/null"

print_section "SENSITIVE FILES"

show_info "Hidden Files" "find /home -name '.*' 2>/dev/null"

SSH_COUNT=$(find /home -name ".ssh" 2>/dev/null | wc -l)

show_info "SSH Keys" "find /home -name .ssh 2>/dev/null"

show_info "Environment Files (.env)" "find / -name '.env' -exec ls -lh {} \; 2>/dev/null"

show_info "Backup Files (.bak)" "find / -name '*.bak' 2>/dev/null"

show_info "Old Configuration Files" "find / -name '*.old' 2>/dev/null"

show_info "Tar Archives" "find / -name '*.tar.gz' 2>/dev/null"

show_info "ZIP Archives" "find / -name '*.zip' 2>/dev/null"

print_section "PROCESS ENUMERATION"

show_info "System Logs" "ls -lah /var/log 2>/dev/null"

show_info "Journal (Recent)" "journalctl -n 30 --no-pager 2>/dev/null"

print_section "LOG ENUMERATION"

show_info "System Logs" "ls -lah /var/log 2>/dev/null"

show_info "Journal (Recent)" "journalctl -n 30 --no-pager 2>/dev/null"

print_section "ENVIRONMENT VARIABLES"

ENV_COUNT=$(find / -name ".env" 2>/dev/null | wc -l)

show_info "Environment Variables" "printenv | sort"

show_info "Current PATH" "echo \$PATH | tr ':' '\n' "

show_info "Current Shell" "echo \$SHELL"

show_info "Home Directory" "echo \$HOME"

show_info "Current Working Directory" "pwd"

show_info "Mounted File Systems" "mount |head -20 | column  -t"


END_TIME=$(date +%s)
EXECUTION_TIME=$((END_TIME - START_TIME))


echo
echo "Interesting Findings"

echo "--------------------"

echo "SUID Files      : $SUID_COUNT"

echo "Capabilities    : $CAP_COUNT"

echo ".env Files      : $ENV_COUNT"

echo "SSH Directories : $SSH_COUNT"


echo
echo -e "${GREEN}"
echo "============================================================"
echo "              Enumeration Completed Successfully"
echo "============================================================"
echo -e "${NC}"

echo "[+] System Information Collected"
echo "[+] User Enumeration Completed"
echo "[+] Network Enumeration Completed"
echo "[+] Privilege Escalation Checks Completed"
echo "[+] Sensitive File Enumeration Completed"
echo "[+] Process Enumeration Completed"
echo "[+] Log Enumeration Completed"
echo "[+] Environment Enumeration Completed"

echo
echo "Execution Time : ${EXECUTION_TIME} seconds"

echo
echo "Review the above output for possible attack vectors."

echo
echo "============================================================"


