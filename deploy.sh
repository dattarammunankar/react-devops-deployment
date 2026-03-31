#!/bin/bash
echo "Ensuring Port 80 is clear..."
sudo fuser -k 80/tcp || true

echo "Stopping old containers..."
docker compose down || true

echo "Starting new container..."
docker compose up -d
