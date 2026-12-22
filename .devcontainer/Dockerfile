FROM kalilinux/kali-rolling
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get full-upgrade -y && apt-get install -y --no-install-recommends \
    docker.io docker-cli docker-buildx docker-compose iptables uidmap \
    qemu-system-x86 qemu-utils ovmf libvirt-daemon-system libvirt-clients virtinst dnsmasq-base \
    kali-linux-headless \
    ca-certificates curl wget git git-lfs gnupg sudo openssh-client \
    build-essential python3 python3-pip python3-venv pipx nodejs npm \
    vim nano tmux htop jq unzip zip xz-utils file \
    iproute2 iputils-ping net-tools dnsutils kmod procps lsof \
 && apt-get clean && rm -rf /var/lib/apt/lists/*
COPY start.sh /usr/local/bin/start-services
COPY win.sh /usr/local/bin/win
RUN chmod +x /usr/local/bin/start-services /usr/local/bin/win
ENV PATH=/root/.local/bin:$PATH
RUN echo 'export PATH="$HOME/.local/bin:$PATH"' | tee /etc/profile.d/localbin.sh >> /root/.bashrc
