# Devatrix Week 1 - Command Outputs

## 1. Python Version
Command:
python3 --version

Result:
Python 3.14.4

## 2. DNS Resolution
Command:
getent ahostsv4 localhost

Result:
127.0.0.1 localhost

## 3. HTTP Response
Command:
curl -I http://localhost:8081

Result:
HTTP/1.0 200 OK

## 4. Listening Port
Command:
sudo ss -ltnp | grep ':8081'

Result:
Python HTTP server listening on 127.0.0.1:8081

## 5. Health Check
Command:
./src/health-check.sh

Result:
Checking Devatrix server...
Server is healthy!

## 6. Troubleshooting
Wrong port:
curl http://127.0.0.1:8090
Result: Connection failed.

Stopped service:
curl http://127.0.0.1:8081
Result: Connection failed.

Permission issue:
cat docs/permission-test.txt
Result: Permission denied.

All three faults were reproduced and fixed.
