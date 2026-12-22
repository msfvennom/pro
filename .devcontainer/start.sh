#!/usr/bin/env bash
# cgroup v2 nesting
if [ -f /sys/fs/cgroup/cgroup.controllers ]; then
  mkdir -p /sys/fs/cgroup/init
  xargs -rn1 < /sys/fs/cgroup/cgroup.procs > /sys/fs/cgroup/init/cgroup.procs 2>/dev/null || true
  sed -e 's/ / +/g' -e 's/^/+/' < /sys/fs/cgroup/cgroup.controllers \
    > /sys/fs/cgroup/cgroup.subtree_control 2>/dev/null || true
fi
# iptables fallback
iptables -t nat -L >/dev/null 2>&1 || {
  update-alternatives --set iptables /usr/sbin/iptables-legacy
  update-alternatives --set ip6tables /usr/sbin/ip6tables-legacy
}
# docker
if ! docker info >/dev/null 2>&1; then
  rm -f /var/run/docker.pid
  setsid nohup dockerd >/var/log/dockerd.log 2>&1 &
  for _ in $(seq 30); do docker info >/dev/null 2>&1 && break; sleep 1; done
fi
# kvm + libvirt
if [ -e /dev/kvm ]; then
  chmod 666 /dev/kvm
  virtlogd -d 2>/dev/null || true
  libvirtd -d 2>/dev/null || true
  echo "KVM: OK"
else
  echo "KVM: missing on this host"
fi
# headroom proxy (restored OpenCode provider points at :8787)
if [ -x /root/.local/bin/headroom ] && ! ss -ltn | grep -q ':8787 '; then
  setsid nohup /root/.local/bin/headroom proxy --port 8787 >/var/log/headroom.log 2>&1 &
fi
docker info >/dev/null 2>&1 && echo "Docker: OK" || echo "Docker: FAIL (/var/log/dockerd.log)"
