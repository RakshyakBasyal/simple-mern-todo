#!/bin/bash

set -euo pipefail

echo "========================================="
echo "Starting EC2 Deployment..."
echo "========================================="

echo "Pulling latest Docker images..."
docker-compose pull

echo "Stopping and recreating containers..."
docker-compose up -d

echo "Checking running containers..."
docker-compose ps

echo "========================================="
echo "Deployment Completed Successfully!"
echo "========================================="