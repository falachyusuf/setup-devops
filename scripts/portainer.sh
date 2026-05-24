#!/bin/bash

set -euo pipefail

STACK_NAME="portainer"
STACK_FILE="swarm/portainer-stack.yml"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
}

error_exit() {
  echo "ERROR: $1"
  exit 1
}

check_dependencies() {
  command -v docker >/dev/null 2>&1 || error_exit "Docker is not installed"
}

check_swarm() {
  SWARM_STATE=$(docker info --format '{{.Swarm.LocalNodeState}}')

  if [ "$SWARM_STATE" != "active" ]; then
    error_exit "Docker Swarm is not initialized"
  fi
}

check_stack_file() {
  [ -f "$STACK_FILE" ] || error_exit "Stack file not found: $STACK_FILE"
}

deploy_stack() {
  log "Deploying Portainer stack..."

  docker stack deploy -c "$STACK_FILE" "$STACK_NAME"

  log "Portainer stack deployed successfully"
}

show_status() {
  log "Portainer services status"

  docker stack services "$STACK_NAME"
}

show_logs() {
  docker service logs -f "${STACK_NAME}_portainer"
}

case "${1:-}" in
  deploy)
    check_dependencies
    check_swarm
    check_stack_file
    deploy_stack
    show_status
    ;;

esac