#!/usr/bin/env bash

set -euo pipefail

timeout=${DB_STARTUP_TIMEOUT:-900}
interval=${DB_HEALTH_INTERVAL:-60}
elapsed=0

while true; do
    status=$(devbox run db:health)
    echo "Database health: $status"

    if [[ "$status" == "READY" ]]; then
        echo "Database is ready."
        exit 0
    fi

    if ((elapsed >= timeout)); then
        echo "ERROR: Database startup timed out after ${timeout} seconds."
        exit 1
    fi

    echo "Polling again in ${interval} seconds..."
    sleep "$interval"
    elapsed=$((elapsed + interval))
done
