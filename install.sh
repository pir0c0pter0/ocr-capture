#!/bin/bash
# install.sh — instala o ocr-capture e registra o atalho global no KDE

set -e

REPO_URL="https://github.com/pir0c0pter0/ocr-capture"
SCRIPT_SRC="ocr-capture"
SCRIPT_DEST="$HOME/.local/bin/ocr-capture"
DESKTOP_DEST="$HOME/.local/share/applications/ocr-capture.desktop"
SHORTCUT_KEY="Meta+Shift+T"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()    { echo -e "${GREEN}[+]${NC} $1"; }
warn()    { echo -e "${YELLOW}[!]${NC} $1"; }
error()   { echo -e "${RED}[x]${NC} $1"; exit 1; }

# --- Dependências ---
check_dep() {
    command -v "$1" &>/dev/null || error "Dependência ausente: '$1'. Instale com: sudo pacman -S $2"
}

info "Verificando dependências..."
check_dep tesseract tesseract
check_dep spectacle spectacle
check_dep wl-copy wl-clipboard
check_dep notify-send libnotify

# Verifica pacote de idioma do tesseract
if ! tesseract --list-langs 2>/dev/null | grep -q "por"; then
    warn "Idioma 'por' não encontrado no tesseract. Instale com: sudo pacman -S tesseract-data-por"
fi

# --- Instala o script ---
info "Instalando script em $SCRIPT_DEST..."
mkdir -p "$HOME/.local/bin"
cp "$SCRIPT_SRC" "$SCRIPT_DEST"
chmod +x "$SCRIPT_DEST"

# --- Cria .desktop ---
info "Criando entrada .desktop..."
mkdir -p "$HOME/.local/share/applications"
cat > "$DESKTOP_DEST" <<EOF
[Desktop Entry]
Type=Application
Name=OCR Capture
Comment=Captura texto da tela via OCR
Exec=$SCRIPT_DEST
Icon=edit-copy
NoDisplay=true
Categories=Utility;
EOF

# --- Registra atalho global no KDE ---
info "Registrando atalho $SHORTCUT_KEY no KDE..."

kwriteconfig6 --file kglobalshortcutsrc \
    --group "services" \
    --group "ocr-capture.desktop" \
    --key "_launch" "$SHORTCUT_KEY" 2>/dev/null || \
kwriteconfig5 --file kglobalshortcutsrc \
    --group "services" \
    --group "ocr-capture.desktop" \
    --key "_launch" "$SHORTCUT_KEY" 2>/dev/null || \
    warn "Não foi possível registrar o atalho automaticamente."

# Recarrega atalhos do KDE
qdbus6 org.kde.kglobalaccel /kglobalaccel org.kde.KGlobalAccel.reloadConfig 2>/dev/null || \
qdbus  org.kde.kglobalaccel /kglobalaccel org.kde.KGlobalAccel.reloadConfig 2>/dev/null || true

echo ""
info "Instalação concluída!"
echo -e "    Atalho: ${GREEN}${SHORTCUT_KEY}${NC} (Super + Shift + T)"
echo -e "    Script: ${GREEN}${SCRIPT_DEST}${NC}"
echo ""
warn "Se o atalho não funcionar, vá em:"
echo "    Configurações do Sistema > Atalhos > Atalhos Personalizados"
echo "    e adicione manualmente o atalho para: $SCRIPT_DEST"
