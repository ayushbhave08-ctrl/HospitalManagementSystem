# Hospital Management System - Containerization & Linux Automation

An end-to-end Java & MySQL database application for managing doctor allocations, patient records, and appointment schedules, containerized with **Docker & Docker Compose** and automated using **Linux Bash scripts**.

## Architecture & DevOps Workflow

```text
+-------------------------+        +-------------------------+
|   hms-java-app          |        |   hms-mysql-db          |
|   (Java 17 / JDBC)      | -----> |   (MySQL 8.0 + Volume)  |
+-------------------------+        +-------------------------+
              ^
              |
+------------------------------------------------------------+
| Linux Automation Scripts (scripts/)                        |
| - backup_mysql.sh  : Scheduled compressed DB dumps         |
| - rotate_logs.sh   : Threshold-based log rotation          |
| - health_check.sh  : Automated container health monitoring |
+------------------------------------------------------------+
```

## Tech Stack

- **Application:** Core Java 17, JDBC, MySQL 8.0
- **Containerization:** Docker (Multi-Stage Build), Docker Compose
- **Automation & OS:** Linux, Bash Shell Scripting, Cron
- **Version Control:** Git, Environment Separation (`.env`)

## Setup & Execution

1. **Configure environment variables:**
   ```bash
   cp .env.example .env
   ```

2. **Start isolated Docker containers:**
   ```bash
   docker compose up -d --build
   ```

3. **Run Linux operational scripts:**
   ```bash
   chmod +x scripts/*.sh
   ./scripts/health_check.sh
   ./scripts/backup_mysql.sh
   ./scripts/rotate_logs.sh
   ```
