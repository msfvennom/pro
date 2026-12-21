FROM kalilinux/kali-rolling

ENV DEBIAN_FRONTEND=noninteractive

# Base tools, Kali headless tool set, QEMU/KVM and noVNC
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    curl \
    wget \
    git \
    sudo \
    vim-tiny \
    nano \
    net-tools \
    iproute2 \
    iputils-ping \
    dnsutils \
    procps \
    python3 \
    python3-pip \
    qemu-system-x86 \
    qemu-utils \
    ovmf \
    novnc \
    websockify \
    apache2 \
    kali-linux-headless \
    tmux \
    htop \
    jq \
    nmap \
    tcpdump \
    netcat-traditional \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Apache listens on port 8080
RUN sed -i 's/Listen 80$/Listen 8080/' /etc/apache2/ports.conf \
    && sed -i 's/<VirtualHost \*:80>/<VirtualHost *:8080>/' /etc/apache2/sites-enabled/000-default.conf

# sshd feature (sshd:1) needs this dir to exist
RUN mkdir -p /var/run/sshd

WORKDIR /workspaces
