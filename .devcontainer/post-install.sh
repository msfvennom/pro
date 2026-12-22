#!/usr/bin/env bash
set -euo pipefail
apt_() { sudo DEBIAN_FRONTEND=noninteractive apt-get "$@"; }
apt_ update

# Plasma 6.8 dropped the X11 session, which VNC needs
if [[ "$(apt-cache policy plasma-session-x11)" == *"Candidate: "[0-9]* ]]; then
  DE=(kali-desktop-kde plasma-session-x11 kwin-x11); SESSION=startplasma-x11
else
  echo "!! No Plasma X11 session in repo: installing XFCE instead"
  DE=(kali-desktop-xfce); SESSION=startxfce4
fi

apt_ install -y "${DE[@]}" dbus dbus-x11 xfonts-base \
  tigervnc-standalone-server tigervnc-tools novnc websockify xrdp

# password (VNC uses max 8 chars)
mkdir -p ~/.vnc && chmod 700 ~/.vnc
PASS="${DESKTOP_PASS:-$(od -An -N4 -tx1 /dev/urandom | tr -d ' \n')}"
PASS="${PASS:0:8}"
( umask 077
  printf '%s\n' "$PASS" > ~/.vnc/pass.txt
  printf '%s\n' "$PASS" | tigervncpasswd -f > ~/.vnc/passwd )
echo "$SESSION" > ~/.vnc/session

# KDE tweaks for a GPU-less container
if [[ $SESSION == startplasma-x11 ]]; then
  kwriteconfig6 --file kwinrc --group Compositing --key Enabled false
  kwriteconfig6 --file kscreenlockerrc --group Daemon --key Autolock false
  kwriteconfig6 --file baloofilerc --group "Basic Settings" --key Indexing-Enabled false
  kwriteconfig6 --file startkderc --group General --key systemdBoot false
fi

# xrdp -> same display as VNC
sudo cp -n /etc/xrdp/xrdp.ini /etc/xrdp/xrdp.ini.orig
awk 'BEGIN{k=1} /^\[/{k=/^\[(Globals|Logging|LoggingPerLogger|Channels)\]/} k' \
  /etc/xrdp/xrdp.ini.orig | sed 's/^;\?autorun=.*/autorun=desk/' \
  | sudo tee /etc/xrdp/xrdp.ini >/dev/null
sudo tee -a /etc/xrdp/xrdp.ini >/dev/null <<'INI'

[desk]
name=Kali Desktop
lib=libvnc.so
ip=127.0.0.1
port=5901
username=na
password=ask
INI
sudo usermod -aG ssl-cert xrdp
sudo ln -sf vnc.html /usr/share/novnc/index.html
