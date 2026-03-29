#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Tarun Jaiswal | Roll: 24BAI10503
# Course: Open Source Software
# Software Audited: Python
# Description: Asks the user three questions interactively,
#              then generates a personalised open source
#              philosophy statement and saves it to a .txt file.
# ============================================================

# --- Alias concept demonstrated via comment and shell alias ---
# An alias is a shortcut for a longer command. For example:
#   alias today='date +%d-%B-%Y'
# We define one below for demonstration, even though we use date directly.
alias today='date +%d-%B-%Y'

# --- Get today's date for the manifesto header ---
DATE=$(date '+%d %B %Y')

# --- Output file named after the current user ---
OUTPUT="manifesto_$(whoami).txt"

echo "=============================================="
echo "  Open Source Manifesto Generator"
echo "  Powered by: Python Audit | OSS Course"
echo "=============================================="
echo ""
echo "  Answer three questions to generate your"
echo "  personal open source philosophy statement."
echo ""

# --- Gather user input interactively using read ---
read -p "  1. Name one open-source tool you use every day: " TOOL
echo ""
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
echo ""
read -p "  3. Name one thing you would build and share freely: " BUILD
echo ""

# --- Validate that none of the inputs are empty ---
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "  [ERROR] All three questions must be answered."
    echo "  Please run the script again and provide all inputs."
    exit 1
fi

# --- String concatenation: build the manifesto paragraph ---
# Using echo with >> to write (append) lines to the output file

# Clear any previous version of the file first
> "$OUTPUT"

# Write the manifesto to the output file line by line
echo "=============================================="  >> "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO"                     >> "$OUTPUT"
echo "  Generated on: $DATE"                          >> "$OUTPUT"
echo "  By: $(whoami)"                                >> "$OUTPUT"
echo "=============================================="  >> "$OUTPUT"
echo ""                                               >> "$OUTPUT"
echo "  Every day, I rely on $TOOL — a tool built"   >> "$OUTPUT"
echo "  not for profit, but for people. It was"       >> "$OUTPUT"
echo "  created by contributors who believed that"    >> "$OUTPUT"
echo "  knowledge should be shared, not locked away." >> "$OUTPUT"
echo ""                                               >> "$OUTPUT"
echo "  To me, freedom means $FREEDOM. That is the"  >> "$OUTPUT"
echo "  same freedom that open source gives every"    >> "$OUTPUT"
echo "  developer: the freedom to read, to change,"  >> "$OUTPUT"
echo "  to learn, and to share without permission."   >> "$OUTPUT"
echo ""                                               >> "$OUTPUT"
echo "  One day, I intend to build $BUILD and release">> "$OUTPUT"
echo "  it openly — because I have benefited from"   >> "$OUTPUT"
echo "  the work of those who shared before me."      >> "$OUTPUT"
echo "  Standing on the shoulders of giants means"    >> "$OUTPUT"
echo "  I owe it to the next person to do the same."  >> "$OUTPUT"
echo ""                                               >> "$OUTPUT"
echo "  Python taught me that a language shaped by"   >> "$OUTPUT"
echo "  community, governed by consensus, and given"  >> "$OUTPUT"
echo "  away freely can become the most widely used"  >> "$OUTPUT"
echo "  language in the world. That is the power"     >> "$OUTPUT"
echo "  of open source."                              >> "$OUTPUT"
echo ""                                               >> "$OUTPUT"
echo "  — $(whoami), $DATE"                           >> "$OUTPUT"
echo "=============================================="  >> "$OUTPUT"

# --- Confirm save and display the manifesto ---
echo "  [SAVED] Your manifesto has been saved to: $OUTPUT"
echo ""
echo "  --- Your Manifesto ---"
echo ""
cat "$OUTPUT"   # Display the contents of the saved file
echo ""
echo "=============================================="
echo "  Done. Share it freely."
echo "=============================================="
