#!/usr/bin/env bash
# Print basic information about the current system.
# Run with: bash ShellScripts/system_info.sh

set -u

echo "===== SYSTEM INFORMATION ====="
echo "User:        $(whoami)"
echo "Date:        $(date)"
echo "Host:        $(hostname)"
echo "Directory:   $(pwd)"
echo "Kernel:      $(uname -s)"
echo "Architecture: $(uname -m)"
echo "=============================="
