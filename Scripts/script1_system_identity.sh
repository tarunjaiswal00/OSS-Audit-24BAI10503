#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Tarun Jaiswal | Roll: 24BAI10503
# Course: Open Source Software
# Software Audited: Python
# Description: Displays a welcome screen with system info
#              and open source license details for the OS.
# ============================================================

# --- Student details  ---
STUDENT_NAME="Tarun Jaiswal"
SOFTWARE_CHOICE="Python"

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                            # Linux kernel version
USER_NAME=$(whoami)                           # Currently logged-in user
HOME_DIR=$HOME                                # Home directory of current user
UPTIME=$(uptime -p)                           # Human-readable uptime
DATETIME=$(date '+%A, %d %B %Y — %H:%M:%S')  # Formatted date and time
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')  # Distro name

# --- Display the system identity report ---
echo "=============================================="
echo "     Open Source Audit — $STUDENT_NAME"
echo "     Software Choice : $SOFTWARE_CHOICE"
echo "=============================================="
echo ""
echo "  System Information"
echo "  ------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  User         : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date/Time    : $DATETIME"
echo ""
echo "  License Information"
echo "  -------------------"
echo "  This operating system runs on the Linux Kernel,"
echo "  which is licensed under the GNU General Public"
echo "  License version 2 (GPL v2)."
echo ""
echo "  GPL v2 guarantees: the freedom to run, study,"
echo "  share, and modify the software."
echo ""
echo "=============================================="
echo "  Audit system ready. Let's explore $SOFTWARE_CHOICE."
echo "=============================================="
