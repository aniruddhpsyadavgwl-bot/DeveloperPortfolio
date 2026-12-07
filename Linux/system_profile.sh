#!/usr/bin/env bash
# Display a basic Linux system profile.
# Run with: bash Linux/system_profile.sh

set -u

section() {
  printf '\n========== %s ==========\n' "$1"
}

section "USER"
whoami

section "DATE AND TIME"
date

section "HOSTNAME"
hostname

section "KERNEL"
uname -a

section "CURRENT DIRECTORY"
pwd

section "DISK SPACE"
df -h

section "MEMORY"
if command -v free >/dev/null 2>&1; then
  free -h
else
  echo "The 'free' command is not available on this system."
fi

section "UPTIME"
uptime

section "END"
echo "System profile completed."
