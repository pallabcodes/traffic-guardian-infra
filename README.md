# Traffic Guardian Infrastructure

Quick-start guide for spinning up the Traffic Guardian development environment.

## 🚀 Quick Start

1. **Start the Infrastructure Stack:**
   ```bash
   docker-compose up -d
   ```

2. **Verify Services are Running:**
   - **PostgreSQL**: `localhost:5432`
   - **MinIO Console**: `http://localhost:9001` (User: `admin`, Pass: `password123`)
   - **Redpanda Console**: `http://localhost:8081`
   - **Redis**: `localhost:6379`

3. **Stop the Stack:**
   ```bash
   docker-compose down
   ```

## 📄 Documentation
For a detailed breakdown of the architecture, data schemas, and service roles, see [INFRA_OVERVIEW.md](./INFRA_OVERVIEW.md).
