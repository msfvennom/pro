# Kali Codespace with Windows VM

Devcontainer: Kali Linux, runs as `root`, SSH on port 2222, Docker-in-Docker, QEMU/KVM and noVNC.
Windows VM: `docker-compose.yml` runs `dockurr/windows` with KVM.

## Start

1. Rebuild the codespace (`.devcontainer` is used).
2. Set a root password for SSH: `passwd`, then connect with `ssh -p 2222 root@localhost`.
3. Start the Windows VM easily using the helper script:

   ```bash
   ./win.sh up
   ```

   (Other commands: `./win.sh status`, `./win.sh logs`, `./win.sh down`)

4. Open port **8006** (noVNC). The first Windows install takes about 15-20 minutes.
5. RDP is on port **3389** (user `kali`, password `kali` by default; set `WIN_USER` and `WIN_PASSWORD` to change).
6. Apache starts on boot and serves on port **8080** (`/var/www/html`).

## Added Features & Tools

- **Kali Linux Root Devcontainer:** Runs as `root` with `kali-linux-headless` toolset plus `tmux`, `htop`, `nmap`, `tcpdump`, `netcat`, and `jq`.
- **Convenience Script (`win.sh`):** Simplifies VM lifecycle management (`up`, `down`, `status`, `logs`).

## Notes

- The codespace needs KVM at `/dev/kvm`. The devcontainer is privileged so KVM works inside it.
- Default VM size is 6G RAM, 2 cores, 32G disk. Set `RAM_SIZE`, `CPU_CORES`, `DISK_SIZE`, `VERSION` to change.
- VM state is in `./windows` (ignored by git). Delete it for a fresh install.
- Apache starts on boot (`port 8080`).
