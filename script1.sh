#!/bin/bash
# Script 1: System Identity Report
# Author: Abhinav | Course: Open Source Software
# Purpose: Displays system information like a welcome screen
# Chosen Software: Git (GPL v2)

# -----------------------------------------------
# SECTION 1: Variables — store student and software info
# -----------------------------------------------
STUDENT_NAME="Abhinav"
SOFTWARE_CHOICE="Git"
SOFTWARE_LICENSE="GNU General Public License version 2 (GPL v2)"

# -----------------------------------------------
# SECTION 2: Command substitution — fetch live system info
# $() runs a command and captures its output into a variable
# -----------------------------------------------
KERNEL=$(uname -r)           # Gets the Linux kernel version
ARCHITECTURE=$(uname -m)     # Gets CPU architecture (x86_64 etc.)
USER_NAME=$(whoami)          # Gets the currently logged-in username
HOSTNAME=$(hostname)         # Gets the machine's hostname
CURRENT_DATE=$(date '+%d %B %Y')        # Formats date as: 29 March 2026
CURRENT_TIME=$(date '+%H:%M:%S')        # Formats time as: 14:35:22
UPTIME=$(uptime -p 2>/dev/null || uptime)  # Gets system uptime

# Gets the Linux distro name from the OS release file
# The file /etc/os-release contains distro information
if [ -f /etc/os-release ]; then
    DISTRO=$(grep "^PRETTY_NAME" /etc/os-release | cut -d= -f2 | tr -d '"')
else
    DISTRO=$(uname -s)   # Fallback: just print the OS name
fi

# -----------------------------------------------
# SECTION 3: Output — display everything formatted
# -----------------------------------------------
echo "=================================================="
echo "       OPEN SOURCE AUDIT — SYSTEM IDENTITY"
echo "=================================================="
echo ""
echo "  Student       : $STUDENT_NAME"
echo "  Software      : $SOFTWARE_CHOICE"
echo ""
echo "--------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "--------------------------------------------------"
echo "  Hostname      : $HOSTNAME"
echo "  Distribution  : $DISTRO"
echo "  Kernel        : $KERNEL"
echo "  Architecture  : $ARCHITECTURE"
echo "  Logged in as  : $USER_NAME"
echo "  Uptime        : $UPTIME"
echo ""
echo "--------------------------------------------------"
echo "  DATE & TIME"
echo "--------------------------------------------------"
echo "  Date          : $CURRENT_DATE"
echo "  Time          : $CURRENT_TIME"
echo ""
echo "--------------------------------------------------"
echo "  OPEN SOURCE LICENSE"
echo "--------------------------------------------------"
echo "  This system runs Linux, licensed under:"
echo "  $SOFTWARE_LICENSE"
echo ""
echo "  Git, our audited software, is also GPL v2."
echo "  This means: freedom to use, study, modify,"
echo "  and share — guaranteed by law."
echo ""
echo "=================================================="
echo "  Audit ready. Let the open source journey begin."
echo "=================================================="