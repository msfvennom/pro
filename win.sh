#!/usr/bin/env bash
set -e

ACTION="${1:-up}"

case "$ACTION" in
    up)
        echo "[*] Starting Windows VM..."
        docker compose up -d
        echo "[*] Windows VM started!"
        echo "    - noVNC web console: http://localhost:8006"
        echo "    - RDP: localhost:3389 (user: kali, pass: kali)"
        ;;
    down)
        echo "[*] Stopping Windows VM..."
        docker compose down
        ;;
    logs)
        docker compose logs -f windows
        ;;
    status)
        docker compose ps
        ;;
    *)
        echo "Usage: ./win.sh [up|down|logs|status]"
        exit 1
        ;;
esac
