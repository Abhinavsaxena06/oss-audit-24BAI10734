#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Abhinav | Course: Open Source Software
# Purpose: Checks if Git is installed, shows its details,
#          and prints a philosophy note using a case statement

# -----------------------------------------------
# SECTION 1: Variable — define the package to inspect
# -----------------------------------------------
PACKAGE="git"   # This is our audited software

# -----------------------------------------------
# SECTION 2: if-then-else — check if Git is installed
# 'command -v' works on ALL systems including JDoodle
# It returns the path to the command if it exists
# -----------------------------------------------
echo "=================================================="
echo "       FOSS PACKAGE INSPECTOR"
echo "=================================================="
echo ""

if command -v $PACKAGE &>/dev/null; then
    echo "  [FOUND] '$PACKAGE' is installed on this system."
    echo ""

    # Get the version using git --version
    VERSION=$(git --version)
    echo "  Version       : $VERSION"

    # Get the path where git is installed
    GIT_PATH=$(command -v git)
    echo "  Installed at  : $GIT_PATH"

    # Show the git help summary (first 5 lines only)
    echo ""
    echo "  --- Git command summary (first 5 lines) ---"
    git --help 2>/dev/null | head -5

else
    echo "  [NOT FOUND] '$PACKAGE' is not installed."
    echo "  On Ubuntu/Debian, install it with:"
    echo "  sudo apt install git"
    echo "  On RHEL/Fedora:"
    echo "  sudo dnf install git"
fi

# -----------------------------------------------
# SECTION 3: case statement — print a philosophy note
# based on which package is being inspected
# case is like a switch statement in other languages
# -----------------------------------------------
echo ""
echo "--------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTE"
echo "--------------------------------------------------"

case $PACKAGE in
    git)
        echo "  Git: Born in 10 days after Linus lost access to"
        echo "  BitKeeper. Proof that open source builds better"
        echo "  tools than proprietary ones — then gives them away."
        ;;
    httpd|apache2)
        echo "  Apache: The web server that powered the early internet."
        echo "  Community-built, free forever under Apache License 2.0."
        ;;
    mysql)
        echo "  MySQL: Open source at the heart of millions of apps."
        echo "  Its dual license story shows open source can be"
        echo "  both free and commercially viable."
        ;;
    vlc)
        echo "  VLC: Built by students in Paris who just wanted"
        echo "  to stream video. Now plays anything, everywhere — free."
        ;;
    python3|python)
        echo "  Python: Shaped entirely by a global community."
        echo "  The PSF license lets anyone learn, build, and share."
        ;;
    *)
        echo "  $PACKAGE: Every open source tool represents"
        echo "  a choice to share knowledge rather than hoard it."
        ;;
esac

echo ""
echo "--------------------------------------------------"
echo "  LICENSE INFORMATION"
echo "--------------------------------------------------"
echo "  Package       : $PACKAGE"
echo "  License       : GNU General Public License v2 (GPL v2)"
echo "  Can modify?   : Yes — source code is freely available"
echo "  Can sell?     : Only if you share your modifications"
echo "  Four freedoms : Use, Study, Modify, Distribute"
echo ""
echo "=================================================="