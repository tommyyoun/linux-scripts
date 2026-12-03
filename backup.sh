#!/bin/bash


# Initial Variables

SRC=$1
DEST=~/backups


# Help Diagnostics

if [ -z "$SRC" ]; then
    echo "Usage: backup.sh <folder>"
    exit 1
fi

mkdir -p "$DEST"

for SRC in "$@"; do
    tar -czf "$DEST/$(basename $SRC)-$(date +%F).tar.gz" "$SRC";
    echo "Backed up $SRC"
done


