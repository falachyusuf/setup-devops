#!/bin/bash

set -e

# Check if Docker is already installed
if command -v docker >/dev/null 2>&1; then
    echo "Docker is already installed."
fi

# Install Docker
echo "Installing Docker..."
sudo apt update
curl -fsSL https://get.docker.com | sh
echo "Docker has been installed."

# Enable Docker to start on boot
if ! systemctl is-enable docker >/dev/null 2>&1; then
    sudo systemctl enable docker
    echo "Docker has been enabled to start on boot."
else
    echo "Docker is already enabled to start on boot."
fi

# Start Docker if it's not already running
if ! systemctl is-active --quiet docker; then
    sudo systemctl start docker
    echo "Docker has been started."
else
    echo "Docker is already running."
fi

# Add the current user to the docker group to run Docker without sudo
if groups $USER | grep -qw docker; then
    echo "User $USER is already in the docker group."
else
    sudo usermod -aG docker $USER
    echo "User $USER has been added to the docker group. Please log out and log back in for the changes to take effect."
fi

# Verify Docker installation
docker --version
docker info
echo "Docker installation and setup is complete."
