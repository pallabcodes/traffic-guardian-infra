#!/bin/bash

# Wait for MinIO to start
echo "Waiting for MinIO..."
sleep 5

# Alias for local minio
mc alias set local http://localhost:9000 admin password123

# Create Buckets
echo "Creating buckets..."
mc mb local/vms-recordings --ignore-existing
mc mb local/vms-snapshots --ignore-existing

# Set Policies (Snapshots public for read, Recordings private)
echo "Setting policies..."
mc anonymous set download local/vms-snapshots

echo "MinIO Setup Complete!"
