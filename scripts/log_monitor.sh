#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <logfile>"
    exit 1
fi

LOGFILE="$1"

PATTERN="error|failed|denied|unauthorized"

COUNT=$(grep -i -E "$PATTERN" "$LOGFILE" | wc -l)

if [ "$COUNT" -gt 0 ]; then
    echo "Found $COUNT potential security issues in $LOGFILE:"
    grep -i -E "$PATTERN" "$LOGFILE"
else
    echo "No potential security issues found in $LOGFILE."
fi