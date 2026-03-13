# ocr-capture

**Author:** Pir0c0pter0 — pir0c0pter0000@gmail.com

Capture qualquer texto visível na tela com um atalho de teclado. Selecione uma região, o texto é extraído via OCR e copiado direto pro clipboard.

Funciona nativamente no **KDE Plasma Wayland**.

---

## Como funciona

1. Pressione `Super + Shift + T`
2. Selecione a área da tela com o mouse
3. O texto extraído é copiado automaticamente pro clipboard
4. Uma notificação confirma o resultado

---

## Dependências

| Pacote | Função |
|---|---|
| `tesseract` | Engine de OCR |
| `tesseract-data-por` | Idioma português |
| `tesseract-data-eng` | Idioma inglês |
| `spectacle` | Captura de tela (KDE Wayland) |
| `wl-clipboard` | Copia o texto pro clipboard Wayland |
| `libnotify` | Notificações do sistema |

Instale tudo de uma vez (Arch/CachyOS/Manjaro):

```bash
sudo pacman -S tesseract tesseract-data-por tesseract-data-eng spectacle wl-clipboard libnotify
```

---

## Instalação

```bash
git clone https://github.com/pir0c0pter0/ocr-capture.git
cd ocr-capture
bash install.sh
```

O script instala o binário em `~/.local/bin/`, cria a entrada `.desktop` e registra o atalho `Super + Shift + T` automaticamente no KDE.

> Se o atalho não aparecer imediatamente, vá em **Configurações do Sistema > Atalhos > Atalhos Personalizados** e adicione manualmente.

---

## Atualização

```bash
bash update.sh
```

Ou, se não tiver o repositório clonado:

```bash
curl -fsSL https://raw.githubusercontent.com/pir0c0pter0/ocr-capture/main/update.sh | bash
```

---

## Remoção

```bash
bash uninstall.sh
```

Remove o script, a entrada `.desktop` e o atalho do KDE.

---

## Compatibilidade

| Ambiente | Suporte |
|---|---|
| KDE Plasma 6 + Wayland | Sim |
| KDE Plasma 5 + Wayland | Sim |
| KDE + X11 | Sim |
| GNOME / Hyprland / Sway | Nao (use `grim` + `slurp`) |

> Para compositors wlroots (Hyprland, Sway), substitua `spectacle` por `grim` + `slurp` no script.

---

## Licenca

MIT
