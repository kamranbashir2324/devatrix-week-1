# Devatrix Networking Report

## 1. DNS Resolution

Command:
getent ahostsv4 localhost

Result:
127.0.0.1 localhost

Explanation:
Localhost resolves to the IPv4 loopback address 127.0.0.1.

## 2. HTTP Test

Command:
curl -I http://localhost:8081

Result:
HTTP/1.0 200 OK

Explanation:
The Devatrix web server successfully responded to the HTTP request.

## 3. TCP Port

Command:
sudo ss -ltnp | grep ':8081'

Result:
Python server listening on 127.0.0.1:8081.

Explanation:
Port 8081 is used by the Devatrix HTTP service.

## 4. Request Flow

localhost
   |
127.0.0.1
   |
TCP Port 8081
   |
Python HTTP Server
   |
HTML Page (200 OK)

## Conclusion

DNS resolution, TCP listening port, and HTTP
communication were tested successfully.
