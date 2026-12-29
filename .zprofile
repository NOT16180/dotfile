if [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    exec niri
fi


# Added by Antigravity CLI installer
export PATH="/home/not/.local/bin:$PATH"
