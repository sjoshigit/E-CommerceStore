#!/bin/bash
set -e

apt-get update -y
apt-get install -y docker.io

systemctl start docker
systemctl enable docker
usermod -aG docker ubuntu

# Create an internal Docker network for inter-service communication
docker network create ecommerce-net || true

DOCKER_USER="${dockerhub_username}"

# Pull all 5 images
docker pull "$DOCKER_USER/ecommerce-user:latest"
docker pull "$DOCKER_USER/ecommerce-products:latest"
docker pull "$DOCKER_USER/ecommerce-cart:latest"
docker pull "$DOCKER_USER/ecommerce-orders:latest"
docker pull "$DOCKER_USER/ecommerce-frontend:latest"

# Run backend services on their exact ports
docker run -d --name user --network ecommerce-net --restart unless-stopped \
  -p 3001:3001 "$DOCKER_USER/ecommerce-user:latest"

docker run -d --name products --network ecommerce-net --restart unless-stopped \
  -p 3002:3002 "$DOCKER_USER/ecommerce-products:latest"

docker run -d --name cart --network ecommerce-net --restart unless-stopped \
  -p 3003:3003 "$DOCKER_USER/ecommerce-cart:latest"

docker run -d --name orders --network ecommerce-net --restart unless-stopped \
  -p 3004:3004 "$DOCKER_USER/ecommerce-orders:latest"

# Run frontend exposed publicly on port 80 (Nginx serves on port 80)
docker run -d --name frontend --network ecommerce-net --restart unless-stopped \
  -p 80:80 "$DOCKER_USER/ecommerce-frontend:latest"
