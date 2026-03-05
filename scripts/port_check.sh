#!/bin/bash

set -euo pipefail

LOG_FILE="logs/port_check.log"

log() {
    local message="$1"
    echo "$(date '+%Y-%m-%d %H:%M:%S') | $message" >> "$LOG_FILE"
}

error_exit() {
    local message="$1"
    log "ERROR: $message"
    echo "Error: $message" >&2
    exit 1
}

check_dependencies() {
    if ! command -v nc >/dev/null 2>&1; then
        error_exit "nc (netcat) is not installed"
    fi
}

validate_input() {
    if [ "$#" -ne 2 ]; then
        error_exit "Usage: $0 <host> <port>"
    fi
}

check_port() {
    local host="$1"
    local port="$2"

    if nc -z "$host" "$port" >/dev/null 2>&1; then
        log "Port $port on $host is open"
        echo "Port $port on $host is open"
    else
        log "Port $port on $host is closed or unreachable"
        echo "Port $port on $host is closed or unreachable" >&2
        exit 1
    fi
}

main() {
    validate_input "$@"
    check_dependencies

    local host="$1"
    local port="$2"

    check_port "$host" "$port"
}

main "$@"