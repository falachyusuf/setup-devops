#!/bin/bash

set -euo pipefail

POSTGRES_DIR="standalone/postgres"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
}

check_directory() {
  [ -d "$POSTGRES_DIR" ] || {
    echo "Directory not found: $POSTGRES_DIR"
    exit 1
  }
}

run_compose() {
  cd "$POSTGRES_DIR"
  docker compose "$@"
}

case "${1:-}" in
  up)
    check_directory
    log "Starting PostgreSQL"
    run_compose up -d
    ;;

  down)
    check_directory
    log "Stopping PostgreSQL"
    run_compose down
    ;;

  restart)
    check_directory
    log "Restarting PostgreSQL"
    run_compose restart
    ;;

  logs)
    check_directory
    log "Fetching PostgreSQL logs"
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