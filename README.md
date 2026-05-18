# Sample Continuous Delivery 3-Tier application

This repository contains a containerized Node.js multi-tier application.

## Application Overview

```text
web <=> api <=> db
```

The folders `web` and `api` contain the application source code for the frontend and backend services respectively.

## Infrastructure

The application currently runs as a containerized multi-tier stack using Docker Compose with:

- Web tier
- API tier
- PostgreSQL database tier
- Internal-only PostgreSQL access
- Persistent database storage
- Internal service networking
- Nginx reverse proxy with centralized routing
- Prometheus metrics collection
- Grafana monitoring dashboards
- Loki centralized container logging
- Promtail container log forwarder
- Automated PostgreSQL backups
- Backup retention cleanup
- Node Exporter host metrics collection

## Architecture

```text
  Client
    |
    v
  Nginx
    |
    v
+--------+
|        |
v        v
Web     API
         |
         v
      Postgres
```

## Observability

```text
Prometheus    - Metrics Collection
Grafana       - Monitoring Dashboards
Loki          - Centralized Log Aggregator
Promtail      - Container Log Forwarder
Node Exporter - Host Metrics Exporter
```

## Service Exposure

|    Service    |      Access        |
| ---           |   ---              |
| Nginx         | Public             | 
| Web           | Internal via Nginx |
| API           | Internal via Nginx |
| PostgreSQL    | Internal Only      |
| Prometheus    | Internal Only      |
| Grafana       | Public             |
| Loki          | Internal Only      |
| Promtail      | Internal Only      |
| Node-exporter | Internal Only      |

## Running the Stack

```bash
docker compose up --build -d
```
