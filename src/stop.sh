#!/bin/bash

cd "$(dirname "$0")/.."

PID_FILE="logs/server.pid"

if [ ! -f "$PID_FILE" ]; then
    echo "Server is not running."
    exit 1
fi

PID=$(cat "$PID_FILE")

if ps -p "$PID" -o args= | grep -q "python3 -m http.server 8081"; then
    kill "$PID"
    rm "$PID_FILE"
    echo "Devatrix server stopped."
else
    echo "Devatrix server process not found."
fi
