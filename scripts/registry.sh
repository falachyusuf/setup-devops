#!/bin/bash

set -euo pipefail

REGISTRY_DIR="standalone/registry"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
}

check_directory() {
  [ -d "$REGISTRY_DIR" ] || {
    echo "Directory not found: $REGISTRY_DIR"
    exit 1
  }
}

run_compose() {
  cd "$REGISTRY_DIR"
  docker compose "$@"
}

case "${1:-}" in
  up)
    check_directory
    log "Starting Registry"
    run_compose up -d
    ;;

  down)
    check_directory
    log "Stopping Registry"
    run_compose down
    ;;

  restart)
    check_directory
    log "Restarting Registry"
    run_compose restart
    ;;

  logs)
    check_directory
    run_compose logs -f
    ;;

  ps)
    check_directory
    run_compose ps
    ;;

  *)
    echo "Usage: $0 {up|down|restart|logs|ps}"
    exit 1
    ;;
esac