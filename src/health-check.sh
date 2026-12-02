#!/bin/bash

echo "Checking Devatrix server..."

if curl -s -f http://127.0.0.1:8081 > /dev/null; then
    echo "Server is healthy!"
else
    echo "Server is not running!"
    exit 1
fi
