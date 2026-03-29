# OSS Capstone Project — The Open Source Audit

**Student Name:** Tarun Jaiswal
**Registration Number:** 24BAI10503
**Course:** Open Source Software (OSS NGMC)
**Slot:** E22
**Software Audited:** Python

---

## About This Project

This repository contains the shell scripts and supporting files for the Open Source Audit capstone project. The project is a structured audit of **Python** — one of the most widely used open-source programming languages in the world — covering its origin story, license, Linux footprint, ecosystem, and a comparison with its closest proprietary alternative.

The full written report is submitted separately as a PDF on the VITyarthi portal.

---

## Repository Structure

```
oss-audit-[rollnumber]/
│
├── README.md                          ← This file
│
├── scripts/
│   ├── script1_system_identity.sh     ← System Identity Report
│   ├── script2_package_inspector.sh   ← FOSS Package Inspector
│   ├── script3_disk_permission_auditor.sh  ← Disk and Permission Auditor
│   ├── script4_log_analyzer.sh        ← Log File Analyzer
│   └── script5_manifesto_generator.sh ← Open Source Manifesto Generator
│
└── report/
    └── OSS_Capstone_Python_Audit_Report.pdf  ← Project report (also submitted on portal)
```

---

## Scripts Overview

### Script 1 — System Identity Report
**File:** `scripts/script1_system_identity.sh`

Displays a welcome screen for the audit environment. Shows the Linux distribution name, kernel version, current user, home directory, system uptime, date/time, and the open-source license that governs the operating system (GPL v2 for the Linux Kernel).

**Shell concepts used:** Variables, command substitution `$()`, `echo`, pipe with `grep` and `cut`, `tr`.

---

### Script 2 — FOSS Package Inspector
**File:** `scripts/script2_package_inspector.sh`

Checks whether Python (`python3`) is installed on the system. Auto-detects the package manager (RPM or dpkg), displays version and license information, and uses a `case` statement to print a philosophy note about the package.

**Shell concepts used:** `if-then-else`, `case` statement, `command -v`, `rpm -qi`, `dpkg -l`, pipe with `grep -E`, `&>/dev/null`.

---

### Script 3 — Disk and Permission Auditor
**File:** `scripts/script3_disk_permission_auditor.sh`

Loops through a list of key system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`) and reports permissions, owner, group, and disk usage. Also performs a Python-specific audit by detecting the installed Python version and checking its library directories.

**Shell concepts used:** Arrays, `for` loop, `[ -d ]` and `[ -f ]` tests, `ls -ld` with `awk`, `du -sh` with `cut`.

---

### Script 4 — Log File Analyzer
**File:** `scripts/script4_log_analyzer.sh`

Reads a log file line by line, counts how many lines contain a specified keyword (defaults to `error`), and prints the last five matching lines. Includes a retry mechanism that searches for alternative log files if the one provided is not found.

**Shell concepts used:** Command-line arguments (`$1`, `$2`), `while IFS= read -r` loop, counter variables with `$(())`, do-while style retry loop, `grep -i` with `tail`.

---

### Script 5 — Open Source Manifesto Generator
**File:** `scripts/script5_manifesto_generator.sh`

Asks the user three interactive questions, then composes a personalised open-source philosophy statement and saves it to a `.txt` file named after the current user. The manifesto references Python's origin story.

**Shell concepts used:** `read -p` for interactive input, input validation with `[ -z ]`, string concatenation, `>>` file append, `>` to clear a file, `alias` concept demonstration, `cat` to display file.

---

## How to Run the Scripts

### Prerequisites
- A Linux system (Ubuntu, Fedora, Debian, RHEL, or any major distribution)
- Bash shell (pre-installed on all Linux systems)
- Python 3 installed (`sudo apt install python3` or `sudo dnf install python3`)

### Step 1 — Clone the repository
```bash
git clone https://github.com/[your-github-username]/oss-audit-[rollnumber].git
cd oss-audit-[rollnumber]
```

### Step 2 — Make all scripts executable
```bash
chmod +x scripts/*.sh
```

### Step 3 — Run each script

**Script 1 — System Identity Report**
```bash
./scripts/script1_system_identity.sh
```
No arguments needed. Displays system information automatically.

---

**Script 2 — FOSS Package Inspector**
```bash
./scripts/script2_package_inspector.sh
```
No arguments needed. Automatically detects and inspects the `python3` package.

---

**Script 3 — Disk and Permission Auditor**
```bash
./scripts/script3_disk_permission_auditor.sh
```
No arguments needed. Automatically audits standard system directories and Python-specific paths.

---

**Script 4 — Log File Analyzer**
```bash
# Basic usage (searches for 'error' by default):
./scripts/script4_log_analyzer.sh /var/log/syslog

# With a custom keyword:
./scripts/script4_log_analyzer.sh /var/log/syslog warning

# On Fedora/RHEL (different log path):
./scripts/script4_log_analyzer.sh /var/log/messages error
```
If the specified log file is not found, the script automatically tries `/var/log/syslog`, `/var/log/messages`, and `/var/log/kern.log` as alternatives.

---

**Script 5 — Open Source Manifesto Generator**
```bash
./scripts/script5_manifesto_generator.sh
```
The script will ask you three questions interactively. Type your answers and press Enter. The output is saved automatically to `manifesto_[yourusername].txt` in the current directory.

---

## Dependencies

| Dependency | Purpose | How to install |
|---|---|---|
| `bash` | Run all shell scripts | Pre-installed on all Linux systems |
| `python3` | Scripts 2 and 3 inspect Python | `sudo apt install python3` (Ubuntu) / `sudo dnf install python3` (Fedora) |
| `rpm` or `dpkg` | Script 2 — package inspection | Pre-installed depending on your distro |
| `awk`, `cut`, `grep` | Scripts 3 and 4 — text processing | Pre-installed on all Linux systems (GNU coreutils) |
| `du`, `df`, `ls` | Script 3 — disk and permission info | Pre-installed on all Linux systems |

---

## Notes

- All scripts are written for **Bash** and have been tested on Ubuntu 22.04 and Fedora 38.
- Scripts include comments on every non-obvious line as required by the course rubric.
- Script 4 requires a readable log file. If you do not have access to `/var/log/syslog`, the script will automatically search for alternatives.
- Script 5 saves output to the current working directory, not to `/var/log`.

---

## License

This project was created for academic purposes as part of the Open Source Software (OSS NGMC) course at VIT. The shell scripts in this repository are released under the [MIT License](https://opensource.org/licenses/MIT).


