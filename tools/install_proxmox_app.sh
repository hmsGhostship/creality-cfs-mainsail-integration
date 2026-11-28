#!/usr/bin/env bash
set -euo pipefail

APP_DIR="/opt/creality-cfs-app"
REPOURLNAME1="https://github.com/hmsGhostship/creality-cfs-mainsail-integration.git"
SERVICE_FILE="/etc/systemd/system/k1c-cfs-app.service"

echo "=== CFS-C Mobile Web App Installer / Updater (Proxmox LXC) ==="

if [ "$(id -u)" -ne 0 ]; then
  echo "Error: Please run this script as root."
  exit 1
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq curl git ca-certificates gnupg python3

if ! command -v node >/dev/null 2>&1 || [ "$(node -v | sed 's/v//' | cut -d. -f1)" -lt 22 ]; then
  echo "Installing Node.js 22 LTS..."
  curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
  apt-get install -y -qq nodejs
fi

if [ -d "$APP_DIR/.git" ]; then
  echo "Updating existing installation in $APP_DIRn.."
  git -C "$APP_DIR" fetch --all
  git -C "$APP_DIR" reset --hard origin/main
else
  echo "Cloning repository into $APP_DIR..."
  rm -rf "$APP_DIR"
  git clone --depth 1 "$REPOURLNAME1" "$APP_DIR"
fi

echo "Installing npm dependencies & building Web App (no Expo account required)..."
cd "$APP_DIR/app"
npm install --no-audit --no-fund
npx expo install react-dom react-native-web @expo/metro-runtime -- --no-audit --no-fund
rm -rf dist
npx expo export --platform web

echo "Configuring systemd web server service on port 8081..."
cat << 'SERVICE' > "$SERVICE_FILE"
[Unit]
Description=CFS-C Mobile Web App Server
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
WorkingDirectory=/opt/creality-cfs-app/app/dist
ExecStart=/usr/bin/python3 -m http.server 8081 --bind 0.0.0.0
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
SERVICE

systemctl daemon-reload
systemctl enable --now k1c-cfs-app.service
systemctl restart k1c-cfs-app.service

IP_ADDR=$(hostname -I | awk '{print $1}')
echo ""
echo "=========================================================="
echo " Installation complete! No Expo account required."
echo " Open on your phone (Safari / Chrome):"
echo "   http://${IP_ADDR}:8081"
echo " Tip: Use 'Share -> Add to Home Screen' for a native icon."
echo "=========================================================="
