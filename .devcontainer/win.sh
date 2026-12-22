#!/usr/bin/env bash
case "${1:-start}" in
  start)
    [ -e /dev/kvm ] || { echo "no /dev/kvm"; exit 1; }
    docker start windows 2>/dev/null || docker run -d --name windows \
      --device /dev/kvm --device /dev/net/tun --cap-add NET_ADMIN --stop-timeout 120 \
      -p 8006:8006 -p 3389:3389 -p 5900:5900 \
      -e VERSION="${WIN_VERSION:-11}" -e RAM_SIZE="${WIN_RAM:-8G}" \
      -e CPU_CORES="${WIN_CPUS:-4}" -e DISK_SIZE="${WIN_DISK:-64G}" \
      -v "${WIN_STORAGE:-/tmp/windows}:/storage" dockurr/windows ;;
  stop) docker stop windows ;;
  logs) docker logs -f windows ;;
  rm)   docker rm -f windows ;;
  *)    echo "usage: win start|stop|logs|rm"; exit 1 ;;
esac
