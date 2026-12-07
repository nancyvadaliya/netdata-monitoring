# Netdata Monitoring Dashboard
#Project Url
https://roadmap.sh/projects/simple-monitoring-dashboard

## Project Overview

This project demonstrates real-time Linux system monitoring using Netdata on an AWS EC2 Ubuntu server.

## Technologies Used

- AWS EC2
- Ubuntu Linux
- Netdata
- Bash Scripting
- Git and GitHub

## Features

- Real-time CPU monitoring
- Memory usage monitoring
- Disk I/O monitoring
- Custom CPU alerts
- Automated Netdata installation
- CPU load testing
- Automated cleanup

## Project Structure

```text
netdata-monitoring/
├── setup.sh
├── test_dashboard.sh
├── cleanup.sh
├── config/
│   └── cpu_usage.conf
├── screenshots/
├── README.md
└── .gitignore
```

## Installation

```bash
chmod +x setup.sh test_dashboard.sh cleanup.sh
./setup.sh
```

## Dashboard

Access the dashboard:

```text
http://YOUR_EC2_PUBLIC_IP:19999
```

## CPU Alert Configuration

- Warning threshold: 80%
- Critical threshold: 90%
- Average monitoring window: 1 minute

## Testing

```bash
./test_dashboard.sh
```

## Cleanup

```bash
./cleanup.sh
```

## Learning Outcomes

- Linux system monitoring
- Netdata installation
- CPU, memory and disk monitoring
- Alert configuration
- Bash automation
- Basic DevOps practices
