#!/bin/bash

set -euo pipefail

REDIS_DIR="standalone/redis"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
}

check_directory() {
  [ -d "$REDIS_DIR" ] || {
    echo "Directory not found: $REDIS_DIR"
    exit 1
  }
}

run_compose() {
  cd "$REDIS_DIR"
  docker compose "$@"
}

case "${1:-}" in
  up)
    check_directory
    log "Starting Redis"
    run_compose up -d
    ;;

  down)
    check_directory
    log "Stopping Redis"
    run_compose down
    ;;

  restart)
    check_directory
    log "Restarting Redis"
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