#!/bin/bash

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJECT_DIR"

echo "DEVATRIX PROJECT SETUP"

echo "Checking Python..."
if ! command -v python3 >/dev/null 2>&1; then
    echo "ERROR: Python 3 is not installed."
    exit 1
fi

python3 --version

echo "Creating folders..."
mkdir -p src logs docs

echo "Checking HTML page..."
if [ -f src/index.html ]; then
    echo "HTML page already exists. Keeping existing page."
else
    echo "Creating sample HTML page..."
    cat > src/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
    <title>Devatrix Sample Page</title>
</head>
<body>
    <h1>Welcome to Devatrix</h1>
    <p>Linux Service Setup & Troubleshooting Toolkit</p>
</body>
</html>
HTML
fi

echo "Setup completed successfully!"
