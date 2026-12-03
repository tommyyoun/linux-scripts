#!/bin/bash
#
# backup.sh: Backup script that will take any n number of files or folders
# and then produce tar file backups of each one, then place them into
# a static backups folder located at ~/backups
#
#
# Usage: ./backup.sh <filename> [filename...]

set -euo pipefail

# Initial Variables

DEST=~/backups


# Input Validation

if [ $# -eq 0 ]; then
    echo "Usage: backup.sh <filename> [filename...]" >&2
    exit 1
fi


mkdir -p "$DEST"

for SRC in "$@"; do
    tar -czf "$DEST/$(basename "$SRC")-$(date +%F).tar.gz" "$SRC"
    echo "Backed up $SRC"
done
