#!/bin/bash
echo "=== Start Docker Deployment ==="
# Installeer docker als het er nog niet is
sudo apt update
sudo apt install -y docker.io docker-compose-v2
sudo systemctl enable --now docker
# Stop oude containers (indien aanwezig)
sudo docker compose down
# Bouw en start de nieuwe containers
sudo docker compose up -d --build
echo "=== Docker Deployment Voltooid ==="
