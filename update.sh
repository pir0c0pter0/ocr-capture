#!/bin/bash
# update.sh — atualiza o ocr-capture puxando a versão mais recente do GitHub

set -e

REPO_URL="https://github.com/pir0c0pter0/ocr-capture"
SCRIPT_DEST="$HOME/.local/bin/ocr-capture"
TMPDIR_UPDATE="$(mktemp -d)"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()  { echo -e "${GREEN}[+]${NC} $1"; }
warn()  { echo -e "${YELLOW}[!]${NC} $1"; }
error() { echo -e "${RED}[x]${NC} $1"; exit 1; }

cleanup() { rm -rf "$TMPDIR_UPDATE"; }
trap cleanup EXIT

command -v git &>/dev/null || error "git não encontrado. Instale com: sudo pacman -S git"

if [ ! -f "$SCRIPT_DEST" ]; then
    warn "ocr-capture não está instalado. Rodando instalação completa..."
    git clone "$REPO_URL" "$TMPDIR_UPDATE/repo"
    cd "$TMPDIR_UPDATE/repo"
    bash install.sh
    exit 0
fi

info "Baixando atualização de $REPO_URL..."
git clone --depth=1 "$REPO_URL" "$TMPDIR_UPDATE/repo"

info "Aplicando atualização..."
cp "$TMPDIR_UPDATE/repo/ocr-capture" "$SCRIPT_DEST"
chmod +x "$SCRIPT_DEST"

echo ""
info "ocr-capture atualizado com sucesso!"
