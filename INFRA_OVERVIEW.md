# Traffic Guardian Infrastructure

This repository manages the **Shared Infrastructure and Local Development Environment** for the Traffic Guardian project. It provides the "plumbing" layer required for the system's services (Video Management, AI Detection, etc.) to operate.

## Architecture Overview

The infrastructure is orchestrated using **Docker Compose**, providing a consistent environment across development and production.

### Core Components

- **Database (PostgreSQL)**: Stores system metadata including Sites, Locations, Channels (RTSP streams), and AI-generated Events.
- **Object Storage (MinIO)**: S3-compatible storage for video recordings and snapshots.
- **Message Broker (Redpanda)**: Kafka-compatible streaming platform for high-throughput video data and event distribution.
- **Caching (Redis)**: Low-latency storage for real-time status and session data.
- **Monitoring (Redpanda Console)**: Visual interface for managing and inspecting message streams.

## Getting Started

### Prerequisites
- Docker and Docker Compose
- `mc` (MinIO Client) - Optional, for manual storage management

### Deployment
To spin up the entire infrastructure stack:

```bash
docker-compose up -d
```

### Automated Setup
The environment is self-bootstrapping:
- **PostgreSQL**: Automatically initializes the schema and mock data via `infrastructure/postgres/init.sql`.
- **MinIO**: Automatically creates required buckets (`vms-recordings`, `vms-snapshots`) via `infrastructure/minio/setup.sh`.

## Repository Structure

- `infrastructure/`: Contains configuration and initialization scripts for specific services.
- `.gitignore`: Configured to ignore local data, logs, and environment secrets.
- `docker-compose.yml`: The primary orchestration file.
