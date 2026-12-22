# last-release = frozen at the latest Kali point release
FROM kalilinux/kali-last-release
RUN apt-get update \
 && apt-get install -y --no-install-recommends sudo curl git ca-certificates procps \
 && useradd -m -s /bin/bash -G sudo kali \
 && echo 'kali ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/kali \
 && chmod 440 /etc/sudoers.d/kali
