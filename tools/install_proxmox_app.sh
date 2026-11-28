#!/usr/bin/env bash
set -euo pipefail

APP_DIR="/opt/creality-cfs-app"
REPO_URL="https://github.com/hmsGhostship/creality-cfs-mainsail-integration.git"
SERVICE_FILE="/etc/systemd/system/k1c-cfs-app.service"

echo "=== CFS-C Mobile App Installer / Updater (Proxmox LXC) ==="

if [ "$(id -u)" -ne 0 ]; then
  echo "Error: Please run this script as root."
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq curl git ca-certificates gnupg

if ! command -v node >/dev/null 2>&1 || [ "$(node -v | sed 's/v//' | cut -d. -f1)" -lt 20 ]; then
  echo "Installing Node.js 20 LTS..."
  curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
  apt-get install -y -qq nodejs
fi

if [ -d "$APP_DIR/.git" ]; then
  echo "Updating existing installation in $APP_DIR..."
  git -C "$APP_DIR" fetch --all
  git -C "$APP_DIR" reset --hard origin/main
else
  echo "Cloning repository into $APP_DIR..."
  rm -rf "$APP_DIR"
  git clone --depth 1 "$REPO_URL" "$APP_DIR"
fi

echo "Installing npm dependencies..."
cd "$APP_DIR/app"
npm install --no-audit --no-fund

echo "Configuring systemd service..."
cat << 'SERVICE' > "$SERVICE_FILE"
[Unit]
Description=CFS-C Mobile App Expo Server
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
WorkingDirectory=/opt/creality-cfs-app/app
Environment=CI=1
ExecStart=/usr/bin/npx expo start --lan --port 8081
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable --now k1c-cfs-app.service
systemctl restart k1c-cfs-app.service

IP_ADDR=$(hostname -I | awk '{print $1}')
echo ""
echo "=========================================================="
echo " Installation complete! CFS-C Mobile App is running 24/7."
echo " Open Expo Go on your phone and enter:"
echo "   exp://${IP_ADDR}:8081"
echo "=========================================================="
