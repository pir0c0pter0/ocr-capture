#!/bin/bash
# uninstall.sh — remove o ocr-capture e o atalho do KDE

set -e

SCRIPT_DEST="$HOME/.local/bin/ocr-capture"
DESKTOP_DEST="$HOME/.local/share/applications/ocr-capture.desktop"

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

info()  { echo -e "${GREEN}[+]${NC} $1"; }
error() { echo -e "${RED}[x]${NC} $1"; }

info "Removendo script..."
rm -f "$SCRIPT_DEST" && echo "    Removido: $SCRIPT_DEST" || error "Script não encontrado."

info "Removendo entrada .desktop..."
rm -f "$DESKTOP_DEST" && echo "    Removido: $DESKTOP_DEST" || error ".desktop não encontrado."

info "Removendo atalho do KDE..."
kwriteconfig6 --file kglobalshortcutsrc \
    --group "services" \
    --group "ocr-capture.desktop" \
    --key "_launch" "none" 2>/dev/null || \
kwriteconfig5 --file kglobalshortcutsrc \
    --group "services" \
    --group "ocr-capture.desktop" \
    --key "_launch" "none" 2>/dev/null || true

qdbus6 org.kde.kglobalaccel /kglobalaccel org.kde.KGlobalAccel.reloadConfig 2>/dev/null || \
qdbus  org.kde.kglobalaccel /kglobalaccel org.kde.KGlobalAccel.reloadConfig 2>/dev/null || true

echo ""
info "ocr-capture removido com sucesso."
