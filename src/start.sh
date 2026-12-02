#!/bin/bash

cd "$(dirname "$0")/.."

PORT=8081

echo "Starting Devatrix server..."

if [ -f logs/server.pid ]; then
    PID=$(cat logs/server.pid)

    if kill -0 "$PID" 2>/dev/null; then
        echo "Server is already running."
        exit 0
    fi
fi

cd src

nohup python3 -m http.server $PORT --bind 127.0.0.1 > ../logs/server.log 2>&1 &

echo $! > ../logs/server.pid

sleep 2

echo "Server started!"
echo "Address: http://127.0.0.1:$PORT"
echo "PID: $(cat ../logs/server.pid)"
