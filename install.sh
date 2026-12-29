#!/usr/bin/env bash
# install.sh — Déploie ces dotfiles sur une nouvelle machine (ex: PC portable)
# Usage: ./install.sh [--dry-run] [--no-backup]
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DRY_RUN=0
DO_BACKUP=1

for arg in "$@"; do
    case "$arg" in
        --dry-run)   DRY_RUN=1 ;;
        --no-backup) DO_BACKUP=0 ;;
        -h|--help)
            echo "Usage: $(basename "$0") [--dry-run] [--no-backup]"
            exit 0
            ;;
        *)
            echo "Option inconnue: $arg" >&2
            exit 1
            ;;
    esac
done

BACKUP_DIR="${HOME}/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
BACKUP_CREATED=0

backup_target() {
    local target="$1"
    [[ "$DO_BACKUP" -eq 1 ]] || return 0
    [[ -e "$target" || -L "$target" ]] || return 0

    local rel="${target#"${HOME}/"}"
    local dest="${BACKUP_DIR}/${rel}"
    if [[ "$DRY_RUN" -eq 1 ]]; then
        echo "  [dry-run backup] ${target} -> ${dest}"
        return 0
    fi
    mkdir -p "$(dirname "$dest")"
    cp -a -- "$target" "$dest"
    BACKUP_CREATED=1
}

install_dir() {
    local src="$1"
    local dst="$2"
    [[ -d "$src" ]] || return 0

    backup_target "$dst"
    if [[ "$DRY_RUN" -eq 1 ]]; then
        echo "  [dry-run dir]  ${src} -> ${dst}"
        return 0
    fi
    mkdir -p "$(dirname "$dst")"
    rm -rf -- "$dst"
    cp -a -- "$src" "$dst"
    echo "  [dir]  ${dst}"
}

install_file() {
    local src="$1"
    local dst="$2"
    [[ -f "$src" ]] || return 0

    backup_target "$dst"
    if [[ "$DRY_RUN" -eq 1 ]]; then
        echo "  [dry-run file] ${src} -> ${dst}"
        return 0
    fi
    mkdir -p "$(dirname "$dst")"
    cp -a -- "$src" "$dst"
    echo "  [file] ${dst}"
}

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
    zsh-highlight-config.zsh
)

HOME_FILES=(
    .gtkrc-2.0
    .p10k.zsh
    .tmux.conf
    .zprofile
    .zshrc
    zsh-highlight-config.zsh
)

echo "==> Installation des dotfiles depuis ${REPO_DIR} vers ${HOME}"

# 1. Dossiers ~/.config/
for dir in "${CONFIG_DIRS[@]}"; do
    install_dir "${REPO_DIR}/${dir}" "${HOME}/.config/${dir}"
done

# 2. Service systemd utilisateur
install_file "${REPO_DIR}/systemd/user/waybar.service" "${HOME}/.config/systemd/user/waybar.service"

# 3. Fichiers ~/.config/
for file in "${CONFIG_FILES[@]}"; do
    install_file "${REPO_DIR}/${file}" "${HOME}/.config/${file}"
done

# 4. Dotfiles ~/
for file in "${HOME_FILES[@]}"; do
    install_file "${REPO_DIR}/${file}" "${HOME}/${file}"
done

# 5. Scripts ~/.local/bin/
if [[ -d "${REPO_DIR}/.local/bin" ]]; then
    for bin in "${REPO_DIR}/.local/bin"/*; do
        [[ -f "$bin" ]] || continue
        install_file "$bin" "${HOME}/.local/bin/$(basename "$bin")"
    done
fi

# 6. Color schemes KDE/Dolphin ~/.local/share/color-schemes/
if [[ -d "${REPO_DIR}/.local/share/color-schemes" ]]; then
    for scheme in "${REPO_DIR}/.local/share/color-schemes"/*; do
        [[ -f "$scheme" ]] || continue
        install_file "$scheme" "${HOME}/.local/share/color-schemes/$(basename "$scheme")"
    done
fi

# 7. Wallpapers ~/Pictures/
if [[ -d "${REPO_DIR}/Pictures" ]]; then
    for wall in "${REPO_DIR}/Pictures"/*; do
        [[ -f "$wall" ]] || continue
        install_file "$wall" "${HOME}/Pictures/$(basename "$wall")"
    done
fi

if [[ "$DRY_RUN" -eq 1 ]]; then
    echo ""
    echo "✓ Dry-run terminé (aucune modification appliquée)."
    exit 0
fi

# 8. Droits d'exécution sur les scripts
chmod +x "${HOME}/.local/bin/gruvbox-toggle" 2>/dev/null || true
chmod +x "${HOME}/.local/bin/spotify-spicetify" 2>/dev/null || true
chmod +x "${HOME}/.config/powermenu.sh" 2>/dev/null || true
chmod +x "${HOME}/.config/waybar/scripts/"*.sh "${HOME}/.config/waybar/scripts/"*.py 2>/dev/null || true

# 9. Adapter automatiquement /home/not si le nom d'utilisateur est différent
if [[ "$HOME" != "/home/not" ]]; then
    echo "==> Adaptation des chemins /home/not -> ${HOME}"
    FILES_TO_PATCH=(
        "${HOME}/.config/waybar/config"
        "${HOME}/.config/waybar/scripts/cava-waybar.py"
        "${HOME}/.config/wlogout/style.css"
        "${HOME}/.config/hypr/hyprpaper.conf"
        "${HOME}/.config/hypr/hyprlock.conf"
        "${HOME}/.config/niri/config.kdl"
        "${HOME}/.config/fastfetch/config.jsonc"
        "${HOME}/.config/spicetify/config-xpui.ini"
        "${HOME}/.zshrc"
        "${HOME}/.zprofile"
        "${HOME}/.gtkrc-2.0"
        "${HOME}/.local/bin/gruvbox-toggle"
    )
    for f in "${FILES_TO_PATCH[@]}"; do
        if [[ -f "$f" ]]; then
            sed -i "s|/home/not|${HOME}|g" "$f"
        fi
    done
fi

# 10. Recharger systemd user si disponible
if command -v systemctl >/dev/null 2>&1; then
    systemctl --user daemon-reload 2>/dev/null || true
    systemctl --user enable waybar.service 2>/dev/null || true
fi

echo ""
echo "✓ Installation terminée !"
if [[ "$BACKUP_CREATED" -eq 1 ]]; then
    echo "  Sauvegarde de l'ancienne config : ${BACKUP_DIR}"
fi
echo ""
echo "Notes post-installation (PC portable) :"
echo "  1. Vérifie les variables GPU AMD dans ~/.zshrc si ton portable n'est pas sur AMD (RADV / radeonsi)."
echo "  2. Installe Oh My Zsh + powerlevel10k + plugins (fzf-tab, zsh-autosuggestions, zsh-syntax-highlighting, you-should-use)."
echo "  3. Pour tmux : git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm puis Prefix + I."
echo "  4. Thèmes externes (GTK Dodge, icônes Delight2) : voir other.txt."
echo "  5. Pour basculer Dark/Light : gruvbox-toggle [dark|light|toggle]"
