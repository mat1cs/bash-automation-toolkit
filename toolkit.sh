#!/bin/bash

COMMAND="$1"

case "$COMMAND" in
    "backup")
        shift
        ./scripts/backup.sh "$@"
        ;;
    "log_monitor")
        shift
        ./scripts/log_monitor.sh "$@"
        ;;
    "port_check")
        shift
        ./scripts/port_check.sh "$@"
        ;;
    "service_status")
        shift
        ./scripts/service_status.sh "$@"
        ;;
    *)
        echo "Usage:"
        echo "  $0 backup <source> <destination>"
        echo "  $0 log_monitor <logfile>"
        echo "  $0 port_check <host> <port>"
        echo "  $0 service_status <service_name>"
        exit 1
        ;;
esac