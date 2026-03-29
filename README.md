# oss-audit-24BAI10734
# OSS Capstone Project — Open Source Audit

## Student Details
| Field | Details |
|---|---|
| Name | Abhinav |
| Roll Number | 24BAI10734 |
| Course | Open Source Software |
| Chosen Software | Git (GPL v2) |

---

## About This Project
This repository contains five shell scripts written as part of
the Open Source Audit capstone project. The audited software
is **Git** — a distributed version control system licensed
under GNU General Public License v2 (GPL v2).

---

## Scripts

### Script 1 — System Identity Report
Displays a system welcome screen showing kernel version,
distro, logged-in user, uptime, date/time, and the open
source license of the OS and audited software.

**Concepts used:** Variables, command substitution `$()`,
`if-else`, `echo`, output formatting.

---

### Script 2 — FOSS Package Inspector
Checks whether Git is installed, displays its version and
installation path, and uses a `case` statement to print an
open source philosophy note about the package.

**Concepts used:** `if-then-else`, `case` statement,
`command -v`, pipes, `grep`.

---

### Script 3 — Disk and Permission Auditor
Loops through key Linux system directories and reports their
size, permissions, and owner. Also checks Git-specific
installation paths.

**Concepts used:** `for` loop, bash arrays, `ls -ld`,
`du -sh`, `awk`, `cut`, `-d` and `-f` flags.

---

### Script 4 — Log File Analyzer
Creates a sample Git operations log file, reads it line by
line, counts keyword matches, calculates error rate, and
prints the last 5 matching lines.

**Concepts used:** `while read` loop, `if-then`, counter
variables, `grep`, `tail`, `wc -l`, heredoc `<< EOF`,
file redirection.

---

### Script 5 — Open Source Manifesto Generator
Asks the user three interactive questions and generates a
personalised open source philosophy statement, saving it
to a `.txt` file.

**Concepts used:** `read -p`, string concatenation, input
validation with `-z`, file writing with `>` and `>>`,
`cat`, `date`, aliases concept.

---

## How to Run the Scripts

### Requirements
- A Linux system (Ubuntu/Debian recommended)
- Git installed: `sudo apt install git`
- Bash shell (pre-installed on all Linux systems)

### Steps
```bash
# Clone this repository
git clone https://github.com/[your-username]/oss-audit-[rollnumber]

# Navigate into the folder
cd oss-audit-[rollnumber]

# Give execute permission to all scripts
chmod +x *.sh

# Run each script
./script1.sh
./script2.sh
./script3.sh
./script4.sh  (analyzes a log file — no arguments needed)
./script5.sh  (interactive — answer 3 questions when prompted)
```

## Dependencies
| Dependency | Purpose | Install command |
|---|---|---|
| bash | Shell interpreter | Pre-installed |
| git | Audited software | `sudo apt install git` |
| coreutils | `ls`, `du`, `wc`, `date` | Pre-installed |
| grep | Pattern matching | Pre-installed |
