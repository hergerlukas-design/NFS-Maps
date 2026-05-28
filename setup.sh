#!/bin/bash
# watgbridge Setup-Skript für Oracle Cloud (Ubuntu 22.04 ARM)
set -e

echo "=== watgbridge Setup ==="

# Docker installieren
echo "[1/4] Docker installieren..."
sudo apt update -q
sudo apt install -y docker.io docker-compose
sudo usermod -aG docker "$USER"

# Verzeichnisse anlegen
echo "[2/4] Verzeichnisse anlegen..."
mkdir -p data

# config.yaml prüfen
echo "[3/4] Konfiguration prüfen..."
if grep -q "<TELEGRAM_BOT_TOKEN>" config.yaml; then
    echo ""
    echo "ACHTUNG: config.yaml enthält noch Platzhalter!"
    echo "Bitte folgende Werte eintragen:"
    echo "  - telegram.token     → von @BotFather"
    echo "  - telegram.owner_id  → von @userinfobot"
    echo ""
    echo "Danach erneut ausführen: ./setup.sh start"
    exit 1
fi

# Container starten
echo "[4/4] Container starten..."
# Gruppe neu laden ohne neu einzuloggen
if ! groups | grep -q docker; then
    exec sg docker "docker compose up -d"
else
    docker compose up -d
fi

echo ""
echo "=== Fertig! ==="
echo "QR-Code anzeigen (WhatsApp verknüpfen):"
echo "  docker logs -f watgbridge"
echo ""
echo "Status prüfen:"
echo "  docker compose ps"
