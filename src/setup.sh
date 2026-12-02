#!/bin/bash

echo "DEVATRIX PROJECT SETUP"

echo "Checking Python..."
python3 --version

echo "Creating folders..."
mkdir -p src logs docs

echo "Checking HTML page..."
if [ -f src/index.html ]; then
    echo "HTML page found."
else
    echo "HTML page missing!"
    exit 1
fi

echo "Setup completed!"
