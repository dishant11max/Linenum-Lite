![Bash](https://img.shields.io/badge/Bash-Script-green)

![Linux](https://img.shields.io/badge/Linux-Kali-blue)

![License](https://img.shields.io/badge/License-MIT-yellow)

![Status](https://img.shields.io/badge/Status-Active-success)

# Linux-Recon-Tool

A lightweight Linux enumeration tool written in Bash for system reconnaissance and privilege escalation assessments.

Built as a learning project to understand Linux internals, enumeration techniques, and common privilege escalation vectors without relying on large automated frameworks.

---

## Features

### System Enumeration
- Current user
- Hostname
- Operating System
- Kernel version
- Architecture
- CPU information
- Memory usage
- Disk usage
- System uptime

### User Enumeration
- Current user groups
- System users
- Logged-in users
- Sudo privileges
- Sudoers configuration

### Network Enumeration
- IPv4 addresses
- Routing table
- DNS configuration
- Listening TCP/UDP ports
- Established network connections

### Privilege Escalation Checks
- SUID binaries
- SGID binaries
- Linux Capabilities
- World writable files
- World writable directories
- PATH variable
- User and system cron jobs
- Cron directories
- Cron service status

### Sensitive File Discovery
- Hidden files
- SSH directories
- Environment files (.env)
- Backup files (.bak)
- Old configuration files
- ZIP archives
- TAR archives

### Process & Service Enumeration
- Running processes
- Running services
- Enabled services

### Log Enumeration
- System logs
- Journal logs

### Environment Enumeration
- Environment variables
- Current shell
- Home directory
- Working directory
- Mounted file systems

---

## Installation

Clone the repository:

```bash
git clone git@github.com:dishant11max/Linux-Recon-Tool.git
cd Linux-Recon-Tool
```

Make the script executable:

```bash
chmod +x linenum-lite.sh
```

Run the tool:

```bash
./linenum-lite.sh
```

---

## Sample Output

Example output is available in:

```text
example-output.txt
```

---

## Project Structure

```
Linux-Recon-Tool/
│
├── linenum-lite.sh
├── README.md
├── LICENSE
├── CHANGELOG.md
├── example-output.txt
└── screenshots/
```

---

## Roadmap

### Version 1.2

- Docker enumeration
- NFS enumeration
- Better log detection
- Command-line arguments
- Output filtering
- Improved summary section

### Future Ideas

- HTML report generation
- JSON output
- Color themes
- Plugin support
- Remote enumeration

---

## Why I Built This

The goal of this project wasn't to recreate tools like LinPEAS.

Instead, the objective was to build an enumeration tool from scratch while understanding every command used. Each feature was added only after learning the underlying Linux concept, making the project both a practical tool and a learning resource.

---

## Disclaimer

This tool is intended for educational purposes and authorized security assessments only.

Do not use it on systems without permission.

---

## License

This project is licensed under the MIT License.
