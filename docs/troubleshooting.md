# Devatrix Troubleshooting Report

## Fault 1: Wrong Port

- Problem: Wrong port 8090 used.
- Command: curl http://127.0.0.1:8090
- Error: Could not connect to server.
- Cause: Server is running on port 8081.
- Fix: Use port 8081.

## Fault 2: Stopped Service

- Problem: HTTP server was stopped.
- Command: curl http://127.0.0.1:8081
- Error: Could not connect to server.
- Cause: Server was not running.
- Fix: ./src/start.sh

## Fault 3: File Permission

- Problem: File read permission removed.
- Command: cat docs/permission-test.txt
- Error: Permission denied.
- Cause: File permission was 000.
- Fix: chmod 644 docs/permission-test.txt

## Result

All three faults were reproduced and fixed successfully.
