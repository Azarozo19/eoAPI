#!/usr/bin/env bash
set -euo pipefail

sudo apt update
sudo apt install -y docker.io docker-compose-v2 python3-pip postgresql-client
sudo usermod -aG docker "$USER"

echo
echo "Bootstrap complete."
echo "Log out and back in (or reboot) before running Docker commands as non-root."
