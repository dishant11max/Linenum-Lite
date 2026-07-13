#!/bin/bash

# Function to print section headers
print_header() {
    echo
    echo "==================================="
    echo "$1"
    echo "==================================="
}

# Function to display a section
show_info()
 {
    print_header "$1"
    eval "$2"
}

echo "==================================="
echo "     Linux Enumeration Tool"
echo "==================================="

show_info "Current User" "whoami"

show_info "Hostname" "hostname"

show_info "Current Directory" "pwd"

show_info "Kernel Version" "uname -r"

show_info "Operating System" "grep PRETTY_NAME /etc/os-release | cut -d= -f2"

show_info "System Uptime" "uptime"

show_info "CPU Information" "lscpu | grep 'Model name'"

show_info "Memory Information" "free -h"

show_info "Disk Usage" "df -h"

show_info "Current User Groups" "groups"

show_info "System Users" "cut -d: -f1 /etc/passwd"

show_info "Sudo Privileges" "sudo -l"

show_info "IPv4 Address" "ip a | grep '^ *inet' | grep  -v '127.0.0.1'| awk '{print \$2}'o | cut -d'/' -f1"

show_info "Routing Table" "ip route"

show_info "DNS Servers" "grep '^nameserver' /etc/resolv.conf"

show_info "Listening Ports" "ss -tuln"

show_info "Active Connections" "ss -tun"

show_info "SUID Files" "find / -perm -4000 2>/dev/null"

show _info "SGID File" "find / -perm -2000 2>/dev/null"

show_info "World Writable Files" "find / -type f -perm -0002 2>/dev/null"

show_info "World Writable Directories " "find / -type d -perm -0002 2>/dev/null"
 
show_info "Hidden Files" "find /home -name '.*' 2>/dev/null"

show_info "SSH Keys" "find /home -name .ssh 2>/dev/null"

show_info "PATH Variable" "echo \PATH"

show_info "Current User Cron Jobs" "crontab -l 2>/dev/null"

show_info "System Crontab" "cat /etc/crontab 2>/dev/null"

show_info "Cron Directories" "ls -la /etc/cron* 2>/dev/null"

show_info "Cron Service" "systemctl status is-active cron 2>/dev/null || systemctl is -active crond 2>/dev/null"

show_info "SUDO Privileges" "sudo -l 2>/dev/null"

show_info "SUDOERS Directory" "ls -la /etc/sudoers.d 2>/dev/null"

show_info "Linux Capabilities" "getcap -r / 2>/dev/null"

show_info "Environment Files (.env)" "find / -name '.env' -exec ls -l {} \; 2>/dev/null"

show_info "Backup Files (.bak)" "find / -name '*.bak' 2>/dev/null"

show_info "Old Configuration Files" "find / -name '*.old' 2>/dev/null"

show_info "Tar Archives" "find / -name '*.tar.gz' 2>/dev/null"

show_info "ZIP Archives" "find / -name '*.zip' 2>/dev/null"
