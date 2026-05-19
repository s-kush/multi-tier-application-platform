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
- Container healthchecks
- GitLab CI pipeline validation
- Ansible-based deployment automation
- Ansible Vault secret management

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

---------------- Observability ----------------

Node Exporter ---> Prometheus ---> Grafana
Docker Logs ---> Promtail -----> Loki -----> Grafana

---------------- Automation ----------------

GitLab CI ---> Ansible ---> Docker Compose Deployment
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


## Prerequisites

- Docker Engine
- Docker Compose
- Git
- Ansible

## Running the Stack

```bash
docker compose up --build -d
```

## Deployment

Deployment is automated using Ansible and Docker Compose.

The deployment workflow includes:

- Repository cloning
- Secret management using Ansible Vault
- Dynamic environment file generation
- Docker Compose stack deployment
- Automated contianer orchestration deployment
- Secrets are securely managed using Ansible Vault

### Run Deployment

```bash
ansible-playbook -i ansible/inventory.ini ansible/deploy.yml \
  --ask-pass \
  --ask-become-pass \
  --ask-vault-pass
```

## CI/CD

A sample GitLab CI pipeline configuration is included in `.gitlab-ci.yml.example`.

The pipeline validates Docker Compose configuration and container image builds.

Execution requires GitLab runners with Docker-in-Docker support.


## Documentation

Presentation materials are available in the `docs/` directory.
