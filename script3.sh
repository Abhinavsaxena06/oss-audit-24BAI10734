#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Abhinav | Course: Open Source Software
# Purpose: Loops through key Linux directories and reports
#          their size, owner, and permissions

# -----------------------------------------------
# SECTION 1: Define the list of directories to audit
# This is a bash array — stores multiple values
# -----------------------------------------------
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/bin" "/usr")

# -----------------------------------------------
# SECTION 2: for loop — go through each directory
# The loop runs once for every item in the DIRS array
# -----------------------------------------------
echo "=================================================="
echo "       DISK AND PERMISSION AUDITOR"
echo "       Open Source Audit — Git Project"
echo "=================================================="
echo ""
echo "  Scanning system directories..."
echo ""
printf "%-15s %-12s %-20s %s\n" "DIRECTORY" "SIZE" "PERMISSIONS" "OWNER"
echo "--------------------------------------------------"

for DIR in "${DIRS[@]}"; do

    # Check if the directory actually exists before inspecting it
    # -d flag checks if it is a directory
    if [ -d "$DIR" ]; then

        # Get permissions and owner using ls -ld
        # awk extracts specific fields: $1=permissions, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')

        # Get directory size using du (disk usage)
        # -s = summary, -h = human readable (KB, MB, GB)
        # 2>/dev/null suppresses permission errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print one formatted line per directory
        printf "%-15s %-12s %-20s %s\n" "$DIR" "$SIZE" "$PERMS" "$OWNER"

    else
        # Directory does not exist on this system
        printf "%-15s %-12s\n" "$DIR" "[NOT FOUND]"
    fi

done

# -----------------------------------------------
# SECTION 3: Check Git's specific config locations
# This shows where Git lives on a Linux system
# -----------------------------------------------
echo ""
echo "=================================================="
echo "  GIT-SPECIFIC DIRECTORY AUDIT"
echo "=================================================="
echo ""

# Array of directories where Git stores its files
GIT_DIRS=("/usr/bin/git" "/usr/lib/git-core" "/etc/gitconfig")

for GDIR in "${GIT_DIRS[@]}"; do

    # Check if it is a file (-f) or directory (-d)
    if [ -f "$GDIR" ]; then
        PERMS=$(ls -l "$GDIR" | awk '{print $1}')
        OWNER=$(ls -l "$GDIR" | awk '{print $3}')
        SIZE=$(du -sh "$GDIR" 2>/dev/null | cut -f1)
        echo "  [FILE]  $GDIR"
        echo "          Size: $SIZE | Permissions: $PERMS | Owner: $OWNER"

    elif [ -d "$GDIR" ]; then
        PERMS=$(ls -ld "$GDIR" | awk '{print $1}')
        OWNER=$(ls -ld "$GDIR" | awk '{print $3}')
        SIZE=$(du -sh "$GDIR" 2>/dev/null | cut -f1)
        echo "  [DIR]   $GDIR"
        echo "          Size: $SIZE | Permissions: $PERMS | Owner: $OWNER"

    else
        echo "  [SKIP]  $GDIR — not found on this system"
    fi

    echo ""
done

# -----------------------------------------------
# SECTION 4: Quick permission explanation
# Helps connect the output to open source concepts
# -----------------------------------------------
echo "=================================================="
echo "  PERMISSION KEY"
echo "=================================================="
echo ""
echo "  r = read   | w = write   | x = execute"
echo "  Format: [type][owner][group][others]"
echo "  Example: drwxr-xr-x = directory,"
echo "           owner can read/write/execute,"
echo "           group and others can read/execute only"
echo ""
echo "  Git runs as the CURRENT USER — no special"
echo "  system user needed. This is by design."
echo "  Unlike Apache (www-data) or MySQL (mysql),"
echo "  Git needs zero elevated privileges."
echo "=================================================="