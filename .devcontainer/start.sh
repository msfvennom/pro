#!/usr/bin/env bash
# (re)start desktop services; safe to re-run
GEOMETRY="${GEOMETRY:-1600x900}"
export DISPLAY=:1 XDG_SESSION_TYPE=x11 LIBGL_ALWAYS_SOFTWARE=1
export XDG_RUNTIME_DIR="/tmp/runtime-$(id -u)"
mkdir -p -m 700 "$XDG_RUNTIME_DIR"
SESSION="$(cat ~/.vnc/session)" || { echo "run post-install.sh first"; exit 1; }

pkill -f 'Xtigervnc :1'; pkill -f 'websockify --web'; sudo pkill -x xrdp
sleep 1
sudo rm -f /tmp/.X1-lock /tmp/.X11-unix/X1 /run/xrdp/xrdp.pid
sudo mkdir -p /run/dbus /tmp/.X11-unix && sudo chmod 1777 /tmp/.X11-unix
pgrep -f 'dbus-daemon --system' >/dev/null || {
  sudo rm -f /run/dbus/pid; sudo dbus-daemon --system --fork; }

bg() { local log=$1; shift; setsid nohup "$@" >"$log" 2>&1 & }

bg /tmp/xvnc.log Xtigervnc :1 -geometry "$GEOMETRY" -depth 24 -rfbport 5901 \
  -localhost=1 -SecurityTypes VncAuth -PasswordFile "$HOME/.vnc/passwd"
for _ in {1..30}; do [[ -S /tmp/.X11-unix/X1 ]] && break; sleep 0.5; done
bg /tmp/desktop.log dbus-run-session -- "$SESSION"
bg /tmp/novnc.log websockify --web=/usr/share/novnc 6080 localhost:5901
sudo /usr/sbin/xrdp

sleep 3
for p in 5901 6080 3389; do
  if (exec 3<>"/dev/tcp/127.0.0.1/$p") 2>/dev/null; then echo "OK   :$p"
  else echo "FAIL :$p (check /tmp/*.log, /var/log/xrdp.log)"; fi
done
