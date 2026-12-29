-- HYPRLAND LUA CONFIGURATION
-- Converted from hyprland.conf
-- #######################################################################################

-- ============================================================================
-- MONITORS
-- ============================================================================

hl.monitor({
    output = "",
    mode = "1920x1080",
    position = "auto",
    scale = 1,
    bitdepth = 8,
})

-- ============================================================================
-- PROGRAMS
-- ============================================================================

local terminal = "kitty"
local fileManager = "thunar"
local menu = "wofi --show drun"

-- ============================================================================
-- AUTOSTART
-- ============================================================================

xwayland-satellite {
}


hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpolkitagent")

    hl.exec_cmd("wl-clipboard-history -t")

    hl.exec_cmd("wl-paste --type text --watch cliphist store")

    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    hl.exec_cmd("xrdb -merge ~/.Xresources")

    hl.exec_cmd("~/.config/hypr/xdg-portal-hyprland")

    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    hl.exec_cmd("waybar & hyprpaper")

    hl.exec_cmd("hyprlock")

    hl.exec_cmd("blueman-applet")

    hl.exec_cmd("nm-applet")

    hl.exec_cmd("nmcli radio wifi on")

    hl.exec_cmd("hyprsunset")

    hl.exec_cmd("hypridle")

    hl.exec_cmd('gsettings set org.gnome.desktop.interface icon-theme "Delight2"')

    hl.exec_cmd('gsettings set org.gnome.desktop.interface gtk-theme "Dodge"')

    hl.exec_cmd("thunar --daemon")

    -- btop / btm sur le workspace 6
    hl.exec_cmd("btm --theme gruvbox", {
        workspace = "6 silent",
    })

    hl.exec_cmd("dunst")
end)

-- ============================================================================
-- ENVIRONMENT VARIABLES
-- ============================================================================

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Marathon-bold")

hl.env("RADV_PERFTEST", "gpl,nggc")
hl.env("DXVK_ASYNC", "1")
hl.env("mesa_glthread", "true")
hl.env("AMD_VULKAN_ICD", "RADV")

-- ============================================================================
-- LOOK AND FEEL
-- ============================================================================

hl.config({
    general = {
        gaps_in = 7,
        gaps_out = 13,

        border_size = 2,

        col = {
            active_border = "rgba(ebdbbedd)",
            inactive_border = "rgba(ebdbbedd)",
        },

        resize_on_border = false,
        allow_tearing = false,

        layout = "master",
    },

    decoration = {
        rounding = 0,
        rounding_power = 2,

        active_opacity = 1,
        inactive_opacity = 1,

        shadow = {
            enabled = false,
            range = 5,
            render_power = 6,
            color = "rgba(ddebdbb2)",
        },

        blur = {
            enabled = false,
            size = 10,
            passes = 2,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})

-- ============================================================================
-- ANIMATION CURVES
-- ============================================================================

hl.curve("easeOutQuint", {
    type = "bezier",
    points = {
        { 0.23, 1.0 },
        { 0.32, 1.0 },
    },
})

hl.curve("easeInOutCubic", {
    type = "bezier",
    points = {
        { 0.65, 0.05 },
        { 0.36, 1.0 },
    },
})

hl.curve("linear", {
    type = "bezier",
    points = {
        { 0.0, 0.0 },
        { 1.0, 1.0 },
    },
})

hl.curve("almostLinear", {
    type = "bezier",
    points = {
        { 0.5, 0.5 },
        { 0.75, 1.0 },
    },
})

hl.curve("quick", {
    type = "bezier",
    points = {
        { 0.15, 0.0 },
        { 0.1, 1.0 },
    },
})

-- ============================================================================
-- ANIMATIONS
-- ============================================================================

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 10,
    bezier = "default",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 5.39,
    bezier = "easeOutQuint",
})

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 4.79,
    bezier = "easeOutQuint",
})

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 4.1,
    bezier = "easeOutQuint",
    style = "popin 87%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1.49,
    bezier = "linear",
    style = "popin 87%",
})

hl.animation({
    leaf = "fadeIn",
    enabled = true,
    speed = 1.73,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "fadeOut",
    enabled = true,
    speed = 1.46,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 3.03,
    bezier = "quick",
})

hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 3.81,
    bezier = "easeOutQuint",
})

hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 4.0,
    bezier = "easeOutQuint",
    style = "fade",
})

hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 1.5,
    bezier = "linear",
    style = "fade",
})

hl.animation({
    leaf = "fadeLayersIn",
    enabled = true,
    speed = 1.79,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "fadeLayersOut",
    enabled = true,
    speed = 1.39,
    bezier = "almostLinear",
})

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade",
})

hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 1.21,
    bezier = "almostLinear",
    style = "fade",
})

hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 1.94,
    bezier = "almostLinear",
    style = "fade",
})

-- ============================================================================
-- DWINDLE
-- ============================================================================

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

-- ============================================================================
-- MASTER
-- ============================================================================

hl.config({
    master = {
        new_status = "master",
    },
})

-- ============================================================================
-- MISC
-- ============================================================================

hl.config({
    misc = {
        force_default_wallpaper = 1,
        disable_hyprland_logo = true,
    },
})

-- ============================================================================
-- INPUT
-- ============================================================================

hl.config({
    input = {
        kb_layout = "fr",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 2,
        sensitivity = -0.5,

        touchpad = {
            natural_scroll = true,
        },
    },
})

-- ============================================================================
-- GESTURES
-- ============================================================================

-- ============================================================================
-- DEVICE
-- ============================================================================

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})

-- ============================================================================
-- WINDOWS AND WORKSPACES
-- ============================================================================

-- Ignore maximize requests from applications

hl.window_rule({
    name = "windowrule-1",

    match = {
        class = ".*",
    },

    suppress_event = "maximize",
})

-- Fix some XWayland dragging issues

hl.window_rule({
    name = "windowrule-2",

    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },

    no_focus = true,
})

-- ============================================================================
-- KEYBINDINGS
-- ============================================================================

require("keybinds")

-- ============================================================================
-- END
-- ============================================================================
