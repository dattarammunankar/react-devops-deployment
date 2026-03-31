#!/bin/bash
echo "Stopping old containers..."
docker compose down || true
echo "Starting new container..."
docker compose up -d
