
# Devatrix – Linux Service Setup & Troubleshooting Toolkit

## Project Overview

This project was developed as part of the Devatrix Technologies Engineering Fellowship Program (Week 1).

It demonstrates basic Linux administration, Bash scripting, service management, networking, and troubleshooting using a local Python HTTP server.

## Technologies Used

- Linux (Ubuntu)
- Bash Shell Scripting
- Python 3
- Git & GitHub
- Networking (DNS, HTTP, TCP)
- curl and ss

## Project Structure

```text
devatrix-week-1/
├── src/
│   ├── index.html
│   ├── setup.sh
│   ├── start.sh
│   ├── stop.sh
│   └── health-check.sh
├── docs/
│   ├── networking.md
│   ├── troubleshooting.md
│   └── permission-test.txt
├── logs/
├── README.md
└── .gitignore
```

## Features

- Checks Python prerequisite and project files.
- Creates project directories automatically.
- Starts a local Python HTTP server on port 8081.
- Records the server process ID and logs.
- Stops the Devatrix service using its process ID.
- Checks service health using curl.
- Tests DNS resolution and HTTP responses.
- Demonstrates common Linux troubleshooting scenarios.

## How to Run

### 1. Setup

```bash
./src/setup.sh
```

### 2. Start Server

```bash
./src/start.sh
```

### 3. Health Check

```bash
./src/health-check.sh
```

### 4. Open Website

```text
http://127.0.0.1:8081
```

### 5. Stop Server

```bash
./src/stop.sh
```

## Networking Tests

Commands used:

```bash
getent ahostsv4 localhost
curl -I http://localhost:8081
sudo ss -ltnp | grep ':8081'
```

The HTTP service returned `200 OK` during testing.

## Troubleshooting

Three issues were simulated and resolved:

1. Wrong port – corrected the port to 8081.
2. Stopped service – restarted the HTTP server.
3. File permission – restored read permission using chmod.

Detailed results are available in `docs/troubleshooting.md`.

## Learning Outcomes

- Linux directory and file management.
- Bash scripting fundamentals.
- Process and service management.
- File permissions.
- Git branching workflow.
- DNS, HTTP, and TCP fundamentals.
- Basic service troubleshooting.

## Security Note

The HTTP server is bound to `127.0.0.1` and is intended for local lab testing only. No credentials or sensitive information are included.

---

**Developed as a hands-on DevOps engineering learning project.**

