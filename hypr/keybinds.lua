-- #######################################################################################
-- HYPRLAND KEYBINDS
-- ~/.config/hypr/keybinds.lua
-- Compatible Hyprland 0.55+
-- #######################################################################################

local terminal = "kitty"
local fileManager = "thunar"
local menu = "fuzzel"

local mainMod = "SUPER"

-- =============================================================================
-- APPLICATIONS
-- =============================================================================

-- SUPER + T
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))

-- SUPER + E
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(terminal .. " nvim"))

-- SUPER + F
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("zen-browser"))

-- SUPER + SHIFT + F
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd("hyprlock"))

-- SUPER + X
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(menu))

-- SUPER + W
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("chromium https://www.icloud.com/"))

-- SUPER + S
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("spotify"))

-- SUPER + SHIFT + S
hl.bind(
    mainMod .. " + SHIFT + S",
    hl.dsp.exec_cmd(
        "chromium --ozone-platform=wayland "
            .. "--enable-features=UseOzonePlatform,VaapiVideoDecodeLinuxGL,Vulkan "
            .. "--disable-features=WaylandWpColorManagerV1 "
            .. "--use-gl=desktop "
            .. "--ignore-gpu-blocklist "
            .. "--app=https://music.apple.com"
    )
)

-- SUPER + D
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("discord"))

-- SUPER + Y
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd(terminal .. " yazi"))

-- SUPER + U
hl.bind(mainMod .. " + U", hl.dsp.exec_cmd(terminal .. " bluetui"))

-- SUPER + SHIFT + W
-- Restart Waybar
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("killall waybar; waybar"))

-- =============================================================================
-- WINDOWS
-- =============================================================================

-- SUPER + A
-- Maximized : utilise l'espace de travail mais conserve gaps/barres
hl.bind(
    mainMod .. " + A",
    hl.dsp.window.fullscreen({
        mode = "maximized",
        action = "toggle",
    })
)

-- SUPER + SHIFT + A
-- Fullscreen réel : occupe tout l'écran
hl.bind(
    mainMod .. " + SHIFT + A",
    hl.dsp.window.fullscreen({
        mode = "fullscreen",
        action = "toggle",
    })
)

-- SUPER + Q
-- Fermer la fenêtre active
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- SUPER + M
-- Quitter Hyprland
--
-- Si tu utilises uwsm, remplace par :
-- hl.dsp.exec_cmd("uwsm stop")
hl.bind(mainMod .. " + M", hl.dsp.exit())

-- SUPER + V
-- Toggle floating
hl.bind(
    mainMod .. " + V",
    hl.dsp.window.float({
        action = "toggle",
    })
)

-- SUPER + P
-- Pseudo-tile
hl.bind(
    mainMod .. " + P",
    hl.dsp.window.pseudo({
        action = "toggle",
    })
)

-- SUPER + J
-- Toggle split
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

-- =============================================================================
-- FOCUS
-- =============================================================================

hl.bind(
    mainMod .. " + left",
    hl.dsp.focus({
        direction = "left",
    })
)

hl.bind(
    mainMod .. " + right",
    hl.dsp.focus({
        direction = "right",
    })
)

hl.bind(
    mainMod .. " + up",
    hl.dsp.focus({
        direction = "up",
    })
)

hl.bind(
    mainMod .. " + down",
    hl.dsp.focus({
        direction = "down",
    })
)

-- =============================================================================
-- MOVE WINDOWS
-- =============================================================================

hl.bind(
    mainMod .. " + SHIFT + left",
    hl.dsp.window.move({
        direction = "left",
    })
)

hl.bind(
    mainMod .. " + SHIFT + right",
    hl.dsp.window.move({
        direction = "right",
    })
)

hl.bind(
    mainMod .. " + SHIFT + up",
    hl.dsp.window.move({
        direction = "up",
    })
)

hl.bind(
    mainMod .. " + SHIFT + down",
    hl.dsp.window.move({
        direction = "down",
    })
)

-- =============================================================================
-- RESIZE WINDOWS
-- =============================================================================

hl.bind(
    mainMod .. " + CTRL + left",
    hl.dsp.window.resize({
        x = -30,
        y = 0,
        relative = true,
    }),
    {
        repeating = true,
    }
)

hl.bind(
    mainMod .. " + CTRL + right",
    hl.dsp.window.resize({
        x = 30,
        y = 0,
        relative = true,
    }),
    {
        repeating = true,
    }
)

hl.bind(
    mainMod .. " + CTRL + up",
    hl.dsp.window.resize({
        x = 0,
        y = -30,
        relative = true,
    }),
    {
        repeating = true,
    }
)

hl.bind(
    mainMod .. " + CTRL + down",
    hl.dsp.window.resize({
        x = 0,
        y = 30,
        relative = true,
    }),
    {
        repeating = true,
    }
)

-- =============================================================================
-- WORKSPACES
-- =============================================================================

-- Existing workspaces on current monitor
hl.bind(
    mainMod .. " + B",
    hl.dsp.focus({
        workspace = "m-1",
    })
)

hl.bind(
    mainMod .. " + N",
    hl.dsp.focus({
        workspace = "m+1",
    })
)

-- Empty workspaces
hl.bind(
    mainMod .. " + SHIFT + B",
    hl.dsp.focus({
        workspace = "e-1",
    })
)

hl.bind(
    mainMod .. " + SHIFT + N",
    hl.dsp.focus({
        workspace = "e+1",
    })
)

-- Relative workspaces
hl.bind(
    mainMod .. " + CTRL + B",
    hl.dsp.focus({
        workspace = "-1",
    })
)

hl.bind(
    mainMod .. " + CTRL + N",
    hl.dsp.focus({
        workspace = "+1",
    })
)

-- =============================================================================
-- MOVE WINDOWS BETWEEN WORKSPACES
-- =============================================================================

-- Move window to next workspace
hl.bind(
    mainMod .. " + G",
    hl.dsp.window.move({
        workspace = "+1",
    })
)

-- Move window to previous workspace
hl.bind(
    mainMod .. " + H",
    hl.dsp.window.move({
        workspace = "-1",
    })
)

-- Move window to next existing workspace on current monitor
hl.bind(
    mainMod .. " + SHIFT + G",
    hl.dsp.window.move({
        workspace = "r+1",
    })
)

-- Move window to previous existing workspace on current monitor
hl.bind(
    mainMod .. " + SHIFT + H",
    hl.dsp.window.move({
        workspace = "r-1",
    })
)

-- =============================================================================
-- WORKSPACES 1-10
-- =============================================================================

for i = 1, 10 do
    local key = tostring(i % 10)

    -- SUPER + [0-9]
    hl.bind(
        mainMod .. " + " .. key,
        hl.dsp.focus({
            workspace = i,
        })
    )

    -- SUPER + SHIFT + [0-9]
    hl.bind(
        mainMod .. " + SHIFT + " .. key,
        hl.dsp.window.move({
            workspace = i,
        })
    )
end

-- =============================================================================
-- SPECIAL WORKSPACE / SCRATCHPAD
-- =============================================================================

-- SUPER + Z
-- Toggle special workspace "magic"
hl.bind(mainMod .. " + Z", hl.dsp.workspace.toggle_special("magic"))

-- SUPER + SHIFT + Z
-- Move active window to special workspace "magic"
hl.bind(
    mainMod .. " + SHIFT + Z",
    hl.dsp.window.move({
        workspace = "special:magic",
    })
)

-- =============================================================================
-- WORKSPACE SCROLL
-- =============================================================================

hl.bind(
    mainMod .. " + mouse_down",
    hl.dsp.focus({
        workspace = "e+1",
    })
)

hl.bind(
    mainMod .. " + mouse_up",
    hl.dsp.focus({
        workspace = "e-1",
    })
)

-- =============================================================================
-- MOUSE
-- =============================================================================

-- SUPER + Left Mouse Button
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), {
    mouse = true,
})

-- SUPER + Right Mouse Button
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), {
    mouse = true,
})

-- =============================================================================
-- MASTER LAYOUT
-- =============================================================================

-- SUPER + SHIFT + U
-- Cycle master orientation
hl.bind(mainMod .. " + SHIFT + U", hl.dsp.layout("orientationcycle"))

-- SUPER + I
-- Focus next window
hl.bind(mainMod .. " + I", hl.dsp.layout("cyclenext"))

-- SUPER + SHIFT + I
-- Focus previous window
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.layout("cycleprev"))

-- SUPER + O
-- Swap current window with master
hl.bind(mainMod .. " + O", hl.dsp.layout("swapwithmaster master"))

-- SUPER + SHIFT + O
-- Focus master
hl.bind(mainMod .. " + SHIFT + O", hl.dsp.layout("focusmaster auto"))

-- SUPER + [
-- Roll next window into master
hl.bind(mainMod .. " + BRACKETLEFT", hl.dsp.layout("rollnext"))

-- SUPER + ]
-- Roll previous window into master
hl.bind(mainMod .. " + BRACKETRIGHT", hl.dsp.layout("rollprev"))

-- SUPER + ;
-- Add master
hl.bind(mainMod .. " + SEMICOLON", hl.dsp.layout("addmaster"))

-- SUPER + SHIFT + ;
-- Remove master
hl.bind(mainMod .. " + SHIFT + SEMICOLON", hl.dsp.layout("removemaster"))

-- =============================================================================
-- VOLUME
-- =============================================================================

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), {
    locked = true,
    repeating = true,
})

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), {
    locked = true,
    repeating = true,
})

hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), {
    locked = true,
    repeating = true,
})

hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), {
    locked = true,
    repeating = true,
})

-- =============================================================================
-- BRIGHTNESS
-- =============================================================================

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), {
    locked = true,
    repeating = true,
})

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), {
    locked = true,
    repeating = true,
})

-- =============================================================================
-- MEDIA
-- =============================================================================

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), {
    locked = true,
})

hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), {
    locked = true,
})

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), {
    locked = true,
})

hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), {
    locked = true,
})

-- =============================================================================
-- SCREENSHOTS
-- =============================================================================

-- SUPER + C
-- Capture active window to clipboard
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("hyprshot -m window -m active --clipboard-only"))

-- SUPER + SHIFT + C
-- Select region and copy to clipboard
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))

-- =============================================================================
-- PRINT SCREEN
-- =============================================================================

-- Print
-- Capture active monitor to clipboard
hl.bind("Print", hl.dsp.exec_cmd("hyprshot -m output -m active --clipboard-only"))

-- SHIFT + Print
-- Select region and copy to clipboard
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))

-- CTRL + Print
-- Capture active monitor and save to disk
hl.bind("CTRL + Print", hl.dsp.exec_cmd("hyprshot -m output -m active"))

-- ALT + Print
-- Capture active window to clipboard
hl.bind("ALT + Print", hl.dsp.exec_cmd("hyprshot -m window -m active --clipboard-only"))
