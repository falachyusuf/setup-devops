#!/bin/bash

set -e

# Install Nginx
echo "Installing Nginx..."

# Check if Nginx is already installed
if dpkg -s nginx >/dev/null 2>&1; then
    echo "Nginx is already installed."
else
    sudo apt update
    sudo apt install -y nginx
    echo "Nginx has been installed."
fi

# Enable Nginx to start on boot
if ! systemctl is-enable nginx >/dev/null 2>&1; then
    sudo systemctl enable nginx
    echo "Nginx has been enabled to start on boot."
else
    echo "Nginx is already enabled to start on boot."
fi

# Start Nginx if it's not already running
if ! systemctl is-active --quiet nginx; then
    sudo systemctl start nginx
    echo "Nginx has been started."
else
    echo "Nginx is already running."
fi

echo "Nginx installation and setup is complete."