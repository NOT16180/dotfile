# Greeting après init complète
if [[ -o interactive ]]; then
    fastfetch
    duf -hide special
fi



# If you come from bash you might have to change your $PATH.
export PATH="$HOME/bin:/usr/local/bin:$PATH"
export MANPATH="/usr/local/man:$MANPATH"
export GOPATH="$HOME/go"
export JAVA_HOME="/usr/lib/jvm/default/"
export PATH="$GOPATH/bin:$PATH"
export PATH="$HOME/.config/emacs/bin:$PATH"
export PATH="$HOME/.spicetify:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"

export ZSH="$HOME/.oh-my-zsh"

export PATH=$PATH:~/go/bin

# Theme
ZSH_THEME="powerlevel10k/powerlevel10k"

# Options
HYPHEN_INSENSITIVE="true"
zstyle ':omz:update' mode auto
zstyle ':omz:update' frequency 1
ENABLE_CORRECTION="true"
HIST_STAMPS="dd.mm.yyyy"

# Plugins
plugins=(
    archlinux
    aliases
    colorize
    docker
    docker-compose
    emacs
    eza
    fzf
    fzf-tab
    git
    kitty
    mvn
    poetry
    python
    rust
    you-should-use
    zoxide
    zsh-autosuggestions
    zsh-history-substring-search
    zsh-syntax-highlighting
    zsh-completions
    extract
    colored-man-pages
    docker
    docker-compose
    kubectl
    helm
    terraform
    aws
    gcloud
    azure
    ansible

    # Programming Languages & Tools
    python
    pip
    node
    npm
    yarn
    golang
    rust

    # Productivity Boosters
    sudo              # Press ESC twice to add sudo to previous command
    extract           # Universal archive extractor (works with .tar, .zip, .gz, etc.)
    z                 # Jump to frequently used directories
    history           # Enhanced history commands
    command-not-found # Suggests package to install for missing commands
    vscode            # VS Code aliases and shortcuts

    # Community Plugins (must be last)
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# =============================================
# USER CONFIGURATION
# =============================================

# Vi mode
bindkey -v

# For starship in emacs env shells
if [ "$TERM" = "dumb" ]; then
    export TERM=xterm-kitty
fi

# Locale
export LANG=fr_FR.UTF-8

# Editor
export EDITOR='nvim'
export VISUAL='nvim'

# FZF Gruvbox theme (suit ~/.config/gruvbox-mode)
if [[ -r "$HOME/.config/gruvbox-mode" && "$(tr -d '[:space:]' < "$HOME/.config/gruvbox-mode")" == "light" ]]; then
    export FZF_DEFAULT_OPTS="--color=fg:#3c3836,bg:#fbf1c7,hl:#b57614,fg+:#282828,bg+:#ebdbb2,hl+:#af3a03,info:#79740e,prompt:#af3a03,spinner:#9d0006,header:#076678"
else
    export FZF_DEFAULT_OPTS="--color=fg:#ebdbb2,bg:#282828,hl:#d79921,fg+:#fbf1c7,bg+:#3c3836,hl+:#fabd2f,info:#b8bb26,prompt:#fe8019,spinner:#fb4934,header:#83a598"
fi

# Compilation flags
export ARCHFLAGS="-arch x86_64"

# =============================================
# PERFORMANCE AMD - GAMING OPTIMIZATIONS
# =============================================

# Driver Vulkan AMD optimisé
export RADV_PERFTEST=gpl,rt
export AMD_VULKAN_ICD=RADV

# DXVK & Proton gaming
export DXVK_ASYNC=1
export PROTON_USE_WINED3D=0
export WINE_FULLSCREEN_FSR=1
export WINE_FULLSCREEN_FSR_STRENGTH=2

# MESA & OpenGL optimisations
export MESA_LOADER_DRIVER_OVERRIDE=radeonsi
export gallium_drv=radeonsi

# Désactiver VSYNC pour plus de FPS
export vblank_mode=0
export __GL_SYNC_TO_VBLANK=0

# GameMode
export SDL_GAMECONTROLLERCONFIG_FILE="$HOME/.config/sdl_gamecontrollerdb.txt"

# =============================================
# PERFORMANCE GÉNÉRALE
# =============================================

export __GL_SHADER_DISK_CACHE=1
export __GL_SHADER_DISK_CACHE_PATH="$HOME/.cache/mesa"
export mesa_glthread=true
export OBS_VKCAPTURE=1
export QT_QPA_PLATFORM=wayland
export QT_STYLE_OVERRIDE=kvantum

# =============================================
# ALIASES
# =============================================

alias swap="find . -name '*.swp' -exec rm -f {} \+"
alias performance='sudo cpupower frequency-set -g performance'
alias schedutil='sudo cpupower frequency-set -g schedutil'
alias powersave='sudo cpupower frequency-set -g powersave'
alias cpumode='cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor'
alias conf='cd $HOME/.config'
alias cc='gcc -Wall'
alias ok='exit'
alias nv='nvim'
alias ya='yazi'
alias cl='clear'
alias zshconf='nv $HOME/.zshrc'
alias cours='cd $HOME/repos/notfile/cours'

# eza (remplace ls)
alias ls='eza --icons --group-directories-first'
alias ll='eza -la --icons --group-directories-first --git'
alias lt='eza --tree --icons --level=2'

# =============================================
# FUNCTIONS
# =============================================

search() {
  local query="$*"
  nohup zen-browser "https://www.google.com/search?q=${(j:+:)query}" >/dev/null 2>&1 &
}

inprnt() {
  magick "$1" +profile "icc,*" -resize 4000 -units PixelsPerInch -density 300 "$2"
}

# =============================================
# TOOLS INIT
# =============================================

# Zoxide
eval "$(zoxide init zsh)"

# NVM — lazy load (évite le I/O au démarrage)
export NVM_DIR="$HOME/.nvm"
nvm() {
    unfunction nvm
    source /usr/share/nvm/init-nvm.sh
    nvm "$@"
}

# OCaml / opam
opam_env() { eval $(opam env); }
[[ ! -r "$HOME/.opam/opam-init/init.zsh" ]] || source "$HOME/.opam/opam-init/init.zsh" > /dev/null 2>&1

# Custom highlight config
source $HOME/zsh-highlight-config.zsh


# Prompt
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
source /usr/share/zsh-theme-powerlevel10k/powerlevel10k.zsh-theme

# =============================================
# SHELL GREETING — one-shot après init
# =============================================



# Vérification rapide de notgalerie.com
check_site_on_launch() {
    local target="https://notgalerie.com"

    # 1. Vérifie le réseau (timeout 1s)
    if ! ping -c 1 -W 1 1.1.1.1 &> /dev/null; then
        echo -e "\e[33m[NET]\e[0m Hors-ligne."
        return
    fi

    # 2. Teste le statut HTTP avec un User-Agent de navigateur
    local http_code=$(curl -s -L -o /dev/null -w "%{http_code}" --connect-timeout 2 -A "Mozilla/5.0 (X11; Linux x86_64)" "$target")

    if [ "$http_code" -eq 200 ]; then
        echo -e "\e[32m[LIVE]\e[0m $target est en ligne"
    else
        echo -e "\e[31m[DOWN]\e[0m $target renvoie le code HTTP: $http_code"
    fi
}

check_site_on_launch


if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi




# Added by Antigravity CLI installer
export PATH="/home/not/.local/bin:$PATH"
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"
alias openbot-cli="node ~/.local/bin/openbot-cli.mjs"
