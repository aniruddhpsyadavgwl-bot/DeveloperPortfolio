#!/usr/bin/env bash
# Count regular files in a directory (not recursively).
# Run with: bash ShellScripts/file_counter.sh [directory]

set -u

target_dir="${1:-.}"

if [[ ! -d "$target_dir" ]]; then
  echo "Error: '$target_dir' is not a directory."
  exit 1
fi

file_count=$(find "$target_dir" -maxdepth 1 -type f | wc -l)

echo "Directory: $target_dir"
echo "Regular files in this directory: $file_count"
