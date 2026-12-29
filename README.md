# dotfile

Ma configuration Gruvbox (Dark / Light dynamique avec `gruvbox-toggle`) sous Arch Linux + Niri / Hyprland.

## Contenu

- **Compositeurs & Barre** : `niri`, `hypr` (Hyprland, Hyprlock, Hyprpaper, Hypridle), `waybar` (+ `systemd/user/waybar.service`), `dunst`, `fuzzel`, `wofi`, `wlogout`, `gammastep`
- **Terminaux & Shell** : `kitty`, `ghostty`, `.zshrc`, `.zprofile`, `.p10k.zsh`, `zsh-highlight-config.zsh`, `.tmux.conf`, `zellij`
- **Éditeur & Outils CLI** : `nvim` (LazyVim), `yazi`, `bat`, `bottom`, `btop`, `cava`, `fastfetch`, `pomogo`
- **Apparence & Thèmes** : `gtk-2.0`, `gtk-3.0`, `gtk-4.0`, `.gtkrc-2.0`, `Kvantum` (`gruvbox` & `gruvbox-light`), `qt5ct`, `qt6ct`, `dolphinrc`, `kdeglobals`, `.local/share/color-schemes/`, `dconf`, `xsettingsd`, `nwg-look`, `spicetify`, `Pictures/` (`not.png`, `not-light.png`)
- **Scripts** : `.local/bin/gruvbox-toggle` (bascule complète Dark/Light), `.local/bin/spotify-spicetify`

## Mettre à jour le repo depuis le PC principal

```bash
cd ~/repos/dotfile
./sync.sh
git status
git add -A && git commit -m "update dotfiles" && git push
```

## Installer sur le PC portable

```bash
git clone git@github.com:NOT16180/dotfile.git ~/repos/dotfile
cd ~/repos/dotfile
./install.sh
```

Option pour prévisualiser sans rien toucher :
```bash
./install.sh --dry-run
```

> `install.sh` sauvegarde automatiquement les fichiers existants dans `~/.dotfiles-backup-YYYYMMDD-HHMMSS/` et adapte automatiquement les chemins `/home/not` si le nom d'utilisateur est différent sur le portable.

## Notes pour le PC portable

- **GPU** : `.zshrc` contient des variables d'optimisation AMD (`RADV_PERFTEST`, `MESA_LOADER_DRIVER_OVERRIDE=radeonsi`, `gallium_drv=radeonsi`). Commente-les si le portable utilise Intel ou NVIDIA.
- **Thèmes & polices** :
  - Voir `other.txt` pour le thème GTK (`Dodge`) et les icônes (`Delight2`).
  - Curseur : `Marathon-bold`
  - Polices utilisées : `Terminess Nerd Font`, `Hack Nerd Font`, `JuliaMono`, `Inter`
- **Zsh / Tmux** :
  - Installer Oh My Zsh, Powerlevel10k et les plugins (`zsh-autosuggestions`, `zsh-syntax-highlighting`, `fzf-tab`, `zsh-completions`, `you-should-use`).
  - Installer TPM pour tmux : `git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm` puis `Ctrl+b` + `I`.
