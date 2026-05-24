#!/bin/bash

set -e

# Checking swarm status
SWARM_STATE=$(docker info --format '{{.Swarm.LocalNodeState}}')

# Initialize Docker Swarm if it's not already active
if [ "$SWARM_STATE" = "active" ]; then
    echo "Docker Swarm is already initialized."
else
    echo "Initializing Docker Swarm..."
    docker swarm init --task-history-limit 1
    echo "Docker Swarm has been initialized."
fi