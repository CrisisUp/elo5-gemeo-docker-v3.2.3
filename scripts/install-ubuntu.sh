#!/usr/bin/env bash
# Ubuntu Server 24.04 LTS: instala Docker Engine + Compose (repositorio oficial) e sobe o Gemeo Digital ELO5
set -euo pipefail

APP_PORT="${APP_PORT:-8083}"

[ "$(id -u)" -eq 0 ] || { echo "Rode com sudo: sudo bash scripts/install-ubuntu.sh"; exit 1; }
apt-get update -y
apt-get install -y ca-certificates curl gnupg git
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
chmod a+r /etc/apt/keyrings/docker.asc
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo $VERSION_CODENAME) stable" > /etc/apt/sources.list.d/docker.list
apt-get update -y
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
systemctl enable --now docker
[ -n "${SUDO_USER:-}" ] && usermod -aG docker "$SUDO_USER" || true
cd "$(dirname "$0")/.."
docker compose up -d --build
sleep 5
HOST_IP="$(hostname -I 2>/dev/null | awk '{print $1}')"
curl -fsS "http://127.0.0.1:${APP_PORT}/healthz" && echo "OK -> http://${HOST_IP:-127.0.0.1}:${APP_PORT}  (guia em /guia/)"