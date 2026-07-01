#!/usr/bin/env bash
# deploy.sh

set -euo pipefail

APP_NAME="sample-python-api"

echo "Building Docker image..."
docker build -t "$APP_NAME:latest" .

echo "Starting service with docker compose..."
docker compose up -d

echo "Checking health..."
sleep 3
curl -f http://localhost:8000/health

echo "Deployment complete."
