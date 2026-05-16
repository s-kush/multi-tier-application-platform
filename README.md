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

## Architecture

```text
  Client
    |
    v
+--------+
|  Web   |
+--------+
    |
    v
+--------+
|  API   |
+--------+
    |
    v
+-------------+
| PostgreSQL  |
+-------------+
```

## Service Exposure

| Service | Access |
| ---     |   ---  |
| Web     | Public |
| API     | Public |
| PostgreSQL | Internal Only |

## Running the Stack

```bash
docker compose up --build -d
```
