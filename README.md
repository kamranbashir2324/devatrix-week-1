
# Devatrix Week 1 – Linux Service Setup & Troubleshooting Toolkit

## Project Overview

This project is part of the Devatrix Technologies Engineering Fellowship Program (2026–27).

The objective is to build a Linux Service Setup and Troubleshooting Toolkit using Linux commands, Bash scripting, Git, and basic networking concepts.

The project demonstrates how to set up, start, stop, monitor, and troubleshoot a local HTTP service on an Ubuntu Linux system.

## Project Objectives

- Automate project setup using Bash scripting.
- Start and stop a local Python HTTP server.
- Monitor service health using a health-check script.
- Understand Linux processes, permissions, and logs.
- Test DNS resolution, HTTP responses, and TCP ports.
- Troubleshoot common Linux service issues.
- Practice Git branches and Pull Requests.

## Technologies Used

- Ubuntu Linux
- Bash Scripting
- Python 3
- Git and GitHub
- HTML
- curl
- ss
- getent
- Linux Process Management

## Project Structure

```text
devatrix-week-1/
│
├── src/
│   ├── index.html
│   ├── setup.sh
│   ├── start.sh
│   ├── stop.sh
│   └── health-check.sh
│
├── docs/
│   ├── networking.md
│   ├── troubleshooting.md
│   ├── permission-test.txt
│   └── command-outputs.md
│
├── screenshots/
│   ├── 01-Devatrix-Website-Top.png
│   ├── 02-Devatrix-Website-Modules.png
│   └── 03-Devatrix-Website-Footer.png
│
├── logs/
├── README.md
└── .gitignore
```

## Project Features

### 1. Automated Setup

The setup script checks Python, creates the required project folders, and verifies the sample HTML page.

Run:

```bash
./src/setup.sh
```

### 2. Start HTTP Service

Starts a local Python HTTP server on port 8081.

Run:

```bash
./src/start.sh
```

Local address:

```text
http://127.0.0.1:8081
```

### 3. Stop HTTP Service

Stops the Devatrix HTTP server using its recorded process ID.

Run:

```bash
./src/stop.sh
```

### 4. Health Monitoring

Checks whether the local HTTP server is responding successfully.

Run:

```bash
./src/health-check.sh
```

### 5. Networking Tests

The project uses:

- `getent` for DNS resolution.
- `curl` for HTTP response testing.
- `ss` for checking listening TCP ports.

Example:

```bash
getent ahostsv4 localhost
curl -I http://localhost:8081
sudo ss -ltnp | grep ':8081'
```

### 6. Troubleshooting

Three common faults were simulated and fixed:

| Fault | Cause | Solution |
|---|---|---|
| Wrong Port | Incorrect port number | Use port 8081 |
| Stopped Service | HTTP server not running | Run start.sh |
| Permission Problem | File permission set to 000 | Run chmod 644 |

Detailed troubleshooting results are available in:

`docs/troubleshooting.md`

## Website Screenshots

### 1. Devatrix Website Homepage

![Devatrix Website Homepage](screenshots/01-Devatrix-Website-Top.png)

### 2. Technical Modules

![Devatrix Technical Modules](screenshots/02-Devatrix-Website-Modules.png)

### 3. Lab Environment and Footer

![Devatrix Website Footer](screenshots/03-Devatrix-Website-Footer.png)

## Documentation

Additional project documentation:

- `docs/networking.md` – DNS, HTTP, and TCP port testing.
- `docs/troubleshooting.md` – Three simulated faults and their solutions.
- `docs/command-outputs.md` – Sanitized command outputs.

## Learning Outcomes

Through this project, I gained practical experience in:

- Linux system administration.
- Bash scripting and automation.
- Linux service and process management.
- File permissions and troubleshooting.
- Basic networking and HTTP communication.
- Git branching and Pull Request workflow.
- Technical documentation.

## Security Notes

- The HTTP server is bound to `127.0.0.1`.
- No public inbound port is required for the local lab.
- No passwords, tokens, or private credentials are stored in the repository.
- The project uses Python's built-in HTTP server.

## Author

**Kamran Bashir**

GitHub: [kamranbashir2324](https://github.com/kamranbashir2324)

## Project Repository

[Devatrix Week 1 – GitHub Repository](https://github.com/kamranbashir2324/devatrix-week-1)

---

**Devatrix Technologies – Engineering Fellowship Program (2026–27)**

**Week 1: Linux, Git & Networking Foundations**

