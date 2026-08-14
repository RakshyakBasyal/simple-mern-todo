#!/bin/bash

set -euo pipefail

# ==========================
# Docker Hub Configuration
# ==========================

USERNAME="rakkkshyakk"
BACKEND_IMAGE="mern-backend"
FRONTEND_IMAGE="mern-frontend"
TAG="latest"

echo "=============================="
echo "Building Backend Image..."
echo "=============================="

docker build -t "$USERNAME/$BACKEND_IMAGE:$TAG" ./backend

echo "=============================="
echo "Building Frontend Image..."
echo "=============================="

docker build -t "$USERNAME/$FRONTEND_IMAGE:$TAG" ./frontend

echo "=============================="
echo "Pushing Backend Image..."
echo "=============================="

docker push "$USERNAME/$BACKEND_IMAGE:$TAG"

echo "=============================="
echo "Pushing Frontend Image..."
echo "=============================="

docker push "$USERNAME/$FRONTEND_IMAGE:$TAG"

echo "========================================="
echo "Build and Push Completed Successfully!"
echo "========================================="