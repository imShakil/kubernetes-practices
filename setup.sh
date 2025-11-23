#!/bin/bash

set -e

if ! command -v docker &> /dev/null; then
    echo "Docker is not installed. Installing..."
    sudo curl -fsSL https://get.docker.com -o get-docker.sh
    sudo sh ./get-docker.sh
    sudo rm get-docker.sh
fi

if ! docker info &> /dev/null; then
    echo "Docker daemon is not running. Starting docker service..."
    systemctl enable --now docker
fi

echo "Docker version: $(docker --version)"
echo "Docker is installed and running..."

# Add current user to docker group
usermod -aG docker $USER
usermod -aG docker ec2-user 2>/dev/null || true
usermod -aG docker ubuntu 2>/dev/null || true

sudo su - $USER


# Install Minikube
if ! command -v minikube &> /dev/null; then
    echo "Minikube is not installed. Installing..."
    curl -LO https://github.com/kubernetes/minikube/releases/latest/download/minikube-linux-amd64
    sudo install minikube-linux-amd64 /usr/local/bin/minikube && rm minikube-linux-amd64
fi

# Install Kubectl
if ! command -v kubectl &> /dev/null; then
    echo "Kubectl is not installed. Installing..."
    curl -LO "XXXXXXXXXXXXXXXXXXXXXXXXXX$(curl -L -s XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX)/bin/linux/amd64/kubectl"
    sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl && rm kubectl
fi
