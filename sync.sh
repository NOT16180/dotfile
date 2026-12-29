#!/usr/bin/env bash
# sync.sh — Récupère la configuration actuelle de cette machine dans le repo dotfile
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if [[ -z "$REPO_DIR" || "$REPO_DIR" == "/" || "$REPO_DIR" == "$HOME" ]]; then
    echo "Erreur: REPO_DIR invalide ($REPO_DIR)" >&2
    exit 1
fi

CONFIG_DIRS=(
    bat
    bottom
    btop
    cava
    dconf
    dunst
    fastfetch
    fuzzel
    gammastep
    ghostty
    gtk-2.0
    gtk-3.0
    gtk-4.0
    hypr
    kitty
    Kvantum
    niri
    nvim
    nwg-look
    pomogo
    qt5ct
    qt6ct
    spicetify
    waybar
    wlogout
    wofi
    xsettingsd
    yazi
    zellij
)

CONFIG_FILES=(
    dolphinrc
    gruvbox-mode
    kdeglobals
    pavucontrol.ini
    powermenu.sh
)

HOME_FILES=(
    .gtkrc-2.0
    .p10k.zsh
    .tmux.conf
    .zprofile
    .zshrc
    zsh-highlight-config.zsh
)

LOCAL_BIN_FILES=(
    gruvbox-toggle
    spotify-spicetify
)

COLOR_SCHEMES=(
    GruvboxDark.colors
    GruvboxLight.colors
)

WALLPAPERS=(
    not.png
    not-light.png
)

echo "==> Synchronisation de la config actuelle vers ${REPO_DIR}"

# 1. Dossiers ~/.config/<dir>
for dir in "${CONFIG_DIRS[@]}"; do
    src="${HOME}/.config/${dir}"
    dst="${REPO_DIR}/${dir}"
    if [[ -d "$src" ]]; then
        rm -rf -- "$dst"
        cp -a -- "$src" "$dst"
        echo "  [dir]  ~/.config/${dir}"
    else
        echo "  [skip] ~/.config/${dir} (absent)"
    fi
done

# Nettoyage des fichiers temporaires/caches copiés
find "$REPO_DIR" -mindepth 2 -name ".git" -exec rm -rf {} + 2>/dev/null || true
find "$REPO_DIR" -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
find "$REPO_DIR" -name "*.pyc" -type f -delete 2>/dev/null || true
rm -f -- "${REPO_DIR}/nvim/nvim.log"
rmdir -- "${REPO_DIR}/hypr/hypr" 2>/dev/null || true
rmdir -- "${REPO_DIR}/spicetify/CustomApps" 2>/dev/null || true
rmdir -- "${REPO_DIR}/spicetify/Extensions" 2>/dev/null || true

# 2. Service systemd utilisateur (waybar)
if [[ -f "${HOME}/.config/systemd/user/waybar.service" ]]; then
    mkdir -p "${REPO_DIR}/systemd/user"
    cp -a -- "${HOME}/.config/systemd/user/waybar.service" "${REPO_DIR}/systemd/user/waybar.service"
    echo "  [file] ~/.config/systemd/user/waybar.service"
fi

# 3. Fichiers ~/.config/<file>
for file in "${CONFIG_FILES[@]}"; do
    src="${HOME}/.config/${file}"
    if [[ -f "$src" ]]; then
        cp -a -- "$src" "${REPO_DIR}/${file}"
        echo "  [file] ~/.config/${file}"
    else
        echo "  [skip] ~/.config/${file} (absent)"
    fi
done

# 4. Dotfiles ~/<file>
for file in "${HOME_FILES[@]}"; do
    src="${HOME}/${file}"
    if [[ -f "$src" ]]; then
        cp -a -- "$src" "${REPO_DIR}/${file}"
        echo "  [home] ~/${file}"
    else
        echo "  [skip] ~/${file} (absent)"
    fi
done

# 5. Scripts ~/.local/bin/
mkdir -p "${REPO_DIR}/.local/bin"
for bin in "${LOCAL_BIN_FILES[@]}"; do
    src="${HOME}/.local/bin/${bin}"
    if [[ -f "$src" ]]; then
        cp -a -- "$src" "${REPO_DIR}/.local/bin/${bin}"
        echo "  [bin]  ~/.local/bin/${bin}"
    else
        echo "  [skip] ~/.local/bin/${bin} (absent)"
    fi
done

# 6. Color schemes KDE/Dolphin ~/.local/share/color-schemes/
mkdir -p "${REPO_DIR}/.local/share/color-schemes"
for scheme in "${COLOR_SCHEMES[@]}"; do
    src="${HOME}/.local/share/color-schemes/${scheme}"
    if [[ -f "$src" ]]; then
        cp -a -- "$src" "${REPO_DIR}/.local/share/color-schemes/${scheme}"
        echo "  [kde]  ~/.local/share/color-schemes/${scheme}"
    else
        echo "  [skip] ~/.local/share/color-schemes/${scheme} (absent)"
    fi
done

# 7. Wallpapers ~/Pictures/
mkdir -p "${REPO_DIR}/Pictures"
for wall in "${WALLPAPERS[@]}"; do
    src="${HOME}/Pictures/${wall}"
    if [[ -f "$src" ]]; then
        cp -a -- "$src" "${REPO_DIR}/Pictures/${wall}"
        echo "  [wall] ~/Pictures/${wall}"
    else
        echo "  [skip] ~/Pictures/${wall} (absent)"
    fi
done

echo ""
echo "✓ Synchronisation terminée."
echo "  Vérifie avec : git status"
