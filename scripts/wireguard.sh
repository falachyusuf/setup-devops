#!/bin/bash

set -euo pipefail

WIREGUARD_DIR="standalone/wireguard"

run_compose() {
  cd "$WIREGUARD_DIR"
  docker compose "$@"
}

case "${1:-}" in
  up)
    run_compose up -d
    ;;

  down)
    run_compose down
    ;;

  restart)
    run_compose restart
    ;;

  logs)
    run_compose logs -f
    ;;

  ps)
    run_compose ps
    ;;

  *)
    echo "Usage: $0 {up|down|restart|logs|ps}"
    exit 1
    ;;
esac