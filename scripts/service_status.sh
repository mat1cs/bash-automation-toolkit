#!/bin/bash

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <service_name>"
    exit 1
fi

SERVICE="$1"

if pgrep "$SERVICE" > /dev/null; then
    echo "Service $SERVICE is running"
else
    echo "Service $SERVICE is not running"
fi

