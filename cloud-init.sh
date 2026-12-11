#!/bin/bash
# First-boot setup for the free Oracle ARM server (runs once, as root, via cloud-init).
# Base only: no app code, no keys. TRI Reel Studio itself is installed later with Prafulla.
set -x
exec > /var/log/tri-setup.log 2>&1
timedatectl set-timezone Asia/Kolkata
# 4 GB swap (helps video renders on 6-12 GB RAM)
if [ ! -f /swapfile ]; then fallocate -l 4G /swapfile && chmod 600 /swapfile && mkswap /swapfile && swapon /swapfile && echo '/swapfile none swap sw 0 0' >> /etc/fstab; fi
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get -y upgrade
apt-get install -y python3 python3-venv python3-pip git ffmpeg fonts-dejavu fontconfig unzip curl \
  sqlite3 htop unattended-upgrades fail2ban
# Poppins (used by the reel renderers)
mkdir -p /usr/share/fonts/truetype/poppins && cd /tmp && \
  for w in Regular Medium SemiBold Bold ExtraBold Black; do
    curl -fsSL -o /usr/share/fonts/truetype/poppins/Poppins-$w.ttf \
      "https://github.com/google/fonts/raw/main/ofl/poppins/Poppins-$w.ttf"; done; fc-cache -f
# Cloudflare Tunnel client (no tunnel yet; set up together later, so no ports are opened)
curl -fsSL -o /tmp/cloudflared.deb https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-arm64.deb && dpkg -i /tmp/cloudflared.deb
# App folder for later
mkdir -p /opt/tri-reel-studio && chown ubuntu:ubuntu /opt/tri-reel-studio
systemctl enable --now unattended-upgrades fail2ban
echo "TRI base setup finished $(date)" > /home/ubuntu/SETUP_DONE.txt
