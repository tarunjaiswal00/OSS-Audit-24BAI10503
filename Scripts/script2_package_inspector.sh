#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Tarun Jaiswal | Roll: 24BAI10503
# Course: Open Source Software
# Software Audited: Python
# Description: Checks if Python is installed, shows version
#              and license info, and prints a philosophy note
#              using a case statement.
# ============================================================

# --- Package name to inspect ---
PACKAGE="python3"

echo "=============================================="
echo "  FOSS Package Inspector — $PACKAGE"
echo "=============================================="
echo ""

# --- Detect package manager and check installation ---
# Different distros use different package managers
if command -v rpm &>/dev/null; then
    # RPM-based systems (Fedora, RHEL, CentOS)
    if rpm -q $PACKAGE &>/dev/null; then
        echo "  [FOUND] $PACKAGE is installed (via RPM)."
        echo ""
        echo "  Package Details:"
        echo "  ----------------"
        rpm -qi $PACKAGE | grep -E 'Version|License|Summary|URL'
    else
        echo "  [NOT FOUND] $PACKAGE is NOT installed on this RPM-based system."
        echo "  Install it with: sudo dnf install python3"
    fi

elif command -v dpkg &>/dev/null; then
    # Debian-based systems (Ubuntu, Debian, Mint)
    if dpkg -l $PACKAGE &>/dev/null 2>&1 | grep -q "^ii"; then
        echo "  [FOUND] $PACKAGE is installed (via dpkg)."
        echo ""
        echo "  Package Details:"
        echo "  ----------------"
        dpkg -l $PACKAGE | grep -E 'Version|Description'
    else
        echo "  [NOT FOUND] $PACKAGE is NOT installed on this Debian-based system."
        echo "  Install it with: sudo apt install python3"
    fi

else
    # Fallback: try calling python3 directly
    if command -v python3 &>/dev/null; then
        echo "  [FOUND] python3 is available on this system."
        echo ""
        echo "  Version : $(python3 --version)"
        echo "  Path    : $(which python3)"
    else
        echo "  [NOT FOUND] python3 could not be detected."
        echo "  Please install Python from: https://www.python.org"
    fi
fi

echo ""
echo "  Philosophy Note (via case statement)"
echo "  -------------------------------------"

# --- case statement: prints a philosophy note based on package name ---
case $PACKAGE in
    python3|python)
        echo "  Python: shaped entirely by community consensus — 'batteries included'"
        echo "  philosophy means you get powerful tools the moment you install it."
        echo "  License: Python Software Foundation License (PSF) — permissive and free."
        ;;
    httpd|apache2)
        echo "  Apache: the web server that built the open internet. Powers ~30%"
        echo "  of all websites globally under the permissive Apache 2.0 license."
        ;;
    mysql|mariadb)
        echo "  MySQL: open source at the heart of millions of apps, with a"
        echo "  dual-license model that tells a fascinating story about commercial OSS."
        ;;
    git)
        echo "  Git: Linus Torvalds built this when proprietary tools failed him."
        echo "  A reminder that open source is often born out of frustration."
        ;;
    vlc)
        echo "  VLC: started by students in Paris who just wanted to watch video."
        echo "  A grassroots project that became the world's most-used media player."
        ;;
    firefox)
        echo "  Firefox: a nonprofit browser fighting for an open web against"
        echo "  corporate dominance — proof that mission matters as much as code."
        ;;
    *)
        echo "  $PACKAGE: an open-source tool contributing to the ecosystem of"
        echo "  freely shared knowledge and collaborative innovation."
        ;;
esac

echo ""
echo "=============================================="
