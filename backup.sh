#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: sudo ./backup.sh team"
    exit 1
fi

TEAM="$1"

if [ ! -d "/srv/$TEAM" ]; then
    echo "/srv/$TEAM does not exist"
    exit 1
fi

FILE="/srv/backups/${TEAM}_$(date +%Y-%m-%d).tar.gz"

tar -czf "$FILE" "/srv/$TEAM" && echo "Backup saved to $FILE"
