#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Tarun Jaiswal | Roll: 24BAI10503
# Course: Open Source Software
# Software Audited: Python
# Description: Loops through key system directories, reports
#              permissions and disk usage. Also checks Python's
#              config directory specifically.
# ============================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "=============================================="
echo "  Disk and Permission Auditor"
echo "=============================================="
echo ""
echo "  Standard System Directory Audit"
echo "  --------------------------------"

# --- Loop through each directory using a for loop ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, and group using awk on ls output
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')   # e.g. drwxr-xr-x
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')   # owner user
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')   # owner group
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1) # disk usage

        echo "  Directory : $DIR"
        echo "  Permissions : $PERMS | Owner: $OWNER | Group: $GROUP | Size: $SIZE"
        echo ""
    else
        # Directory doesn't exist on this system
        echo "  [SKIP] $DIR does not exist on this system."
        echo ""
    fi
done

echo "  Python-Specific Directory Audit"
echo "  --------------------------------"

# --- Check common Python-related directories ---
# Python stores its libraries, configs, and site-packages in predictable locations

PYTHON_DIRS=(
    "/usr/lib/python3"
    "/usr/lib64/python3"
    "/usr/local/lib/python3"
    "/etc/python3"
    "/usr/bin/python3"
)

# Find the actual python3 version to build the correct path
PYTHON_VERSION=$(python3 --version 2>/dev/null | awk '{print $2}' | cut -d. -f1,2)

# Add the versioned site-packages path if python3 is available
if [ -n "$PYTHON_VERSION" ]; then
    PYTHON_DIRS+=("/usr/lib/python${PYTHON_VERSION}")
    PYTHON_DIRS+=("/usr/local/lib/python${PYTHON_VERSION}/dist-packages")
    echo "  Detected Python version: $PYTHON_VERSION"
    echo ""
fi

# --- Loop through Python directories and report ---
for PYDIR in "${PYTHON_DIRS[@]}"; do
    if [ -d "$PYDIR" ]; then
        PERMS=$(ls -ld "$PYDIR" | awk '{print $1}')
        OWNER=$(ls -ld "$PYDIR" | awk '{print $3}')
        GROUP=$(ls -ld "$PYDIR" | awk '{print $4}')
        SIZE=$(du -sh "$PYDIR" 2>/dev/null | cut -f1)
        echo "  [FOUND] $PYDIR"
        echo "  Permissions : $PERMS | Owner: $OWNER | Group: $GROUP | Size: $SIZE"
        echo ""
    elif [ -f "$PYDIR" ]; then
        # Handle the case where the path points to a file (like /usr/bin/python3)
        PERMS=$(ls -l "$PYDIR" | awk '{print $1}')
        OWNER=$(ls -l "$PYDIR" | awk '{print $3}')
        echo "  [FILE] $PYDIR"
        echo "  Permissions : $PERMS | Owner: $OWNER"
        echo ""
    else
        echo "  [NOT FOUND] $PYDIR"
        echo ""
    fi
done

echo "=============================================="
echo "  Audit complete."
echo "=============================================="
