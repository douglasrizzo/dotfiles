-- #######################################################################################
-- HYPRLAND CONFIG - Migrated from bspwm + sxhkd, then from hyprlang (.conf) to Lua
-- #######################################################################################

-- Refer to the wiki for more information.
-- https://wiki.hypr.land/configuring/


----------------
---- MONITORS ----
----------------

-- See https://wiki.hypr.land/configuring/core/monitors/
-- change the DPI scaling of one of the monitors
-- explicit positions: "auto" lays outputs out left-to-right in detection order, which
-- follows GPU order (HDMI is wired to the NVIDIA card, eDP to the Intel one), so it flips.
-- eDP is 2560x1600 / 1.33 scale = 1920x1200 logical px, so the HDMI monitor starts at x=1920,
-- and eDP sits 1440 - 1200 = 240 px lower so both bottoms line up.
hl.monitor({ output = "eDP-1", mode = "preferred", position = "0x240", scale = 1.33 })
hl.monitor({ output = "HDMI-A-1", mode = "preferred", position = "1920x0", scale = 1 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })


-------------------
---- MY PROGRAMS ----
-------------------

-- Set programs that you use
local terminal    = "ghostty"
local fileManager = "nemo"
local browser     = "zen-browser"
local locker      = "hyprlock"
local scrotDir    = "~/Pictures/screenshots"


---------------
---- AUTOSTART ----
---------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
hl.on("hyprland.start", function()
    hl.exec_cmd('gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"')
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("nm-applet")
    -- hl.exec_cmd("mega-sync")
end)

-----------------------------
---- ENVIRONMENT VARIABLES ----
-----------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("GTK_THEME", "Adwaita:dark")
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")

-----------------
---- PERMISSIONS ----
-----------------

-- See https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")


-------------------
---- LOOK AND FEEL ----
-------------------

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 20,

        border_size = 2,

        -- https://wiki.hypr.land/configuring/core/config-options/ for info about colors
        col = {
            active_border   = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = true,

        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 10,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = "rgba(1a1a1aee)",
        },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },

        dim_inactive = true,
        dim_strength = 0.2,
    },

    -- Replaces the old WLR_NO_HARDWARE_CURSORS env var workaround for Nvidia cursor corruption
    cursor = {
        no_hardware_cursors = 2,
    },

    animations = {
        enabled = true,
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = 0,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = true, -- If true disables the random hyprland logo / anime girl background. :(
    },

    -- eDP-1 runs at fractional scaling (1.33) - without this, XWayland apps render blurry
    xwayland = {
        force_zero_scaling = true,
    },
})

-- Default curves, see https://wiki.hypr.land/configuring/core/animations/
hl.curve("easeOutQuint",   { type = "bezier", points = { { 0.23, 1 },    { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear",         { type = "bezier", points = { { 0, 0 },       { 1, 1 } } })
hl.curve("almostLinear",   { type = "bezier", points = { { 0.5, 0.5 },   { 0.75, 1 } } })
hl.curve("quick",          { type = "bezier", points = { { 0.15, 0 },    { 0.1, 1 } } })

-- Default animations, see https://wiki.hypr.land/configuring/core/animations/
hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "slidefade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "slidefade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "slidefade" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 7,    bezier = "quick" })

-- Ref https://wiki.hypr.land/configuring/core/rules/workspace-rules/
-- "Smart gaps" / "No gaps when only"
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
hl.window_rule({
    name  = "no-gaps-wtv1",
    match = { float = false, workspace = "w[tv1]" },
    border_size = 0,
    rounding    = 0,
})
hl.window_rule({
    name  = "no-gaps-f1",
    match = { float = false, workspace = "f[1]" },
    border_size = 0,
    rounding    = 0,
})

-- disable animations for wofi, because they look weird and cause input lag
hl.layer_rule({ match = { namespace = "wofi" }, no_anim = true })

-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
-- hl.config({
--     dwindle = {
--         preserve_split = true, -- You probably want this
--     },
-- })


-----------
---- INPUT ----
-----------

-- https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "intl",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = false,
        },
    },

    -- See https://wiki.hypr.land/configuring/core/binds/gestures/
    -- 3-finger swipe: opposite direction from before, to match macOS workspace switching
    gestures = {
        workspace_swipe_invert           = false,
        workspace_swipe_distance         = 250,
        workspace_swipe_cancel_ratio     = 0.2,
        workspace_swipe_min_speed_to_force = 10,
    },
})

hl.gesture({ fingers = 3, direction = "up",         scale = 1.5, action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "swipe",       mods = "SUPER", action = "move" })
hl.gesture({ fingers = 3, direction = "horizontal",  action = "workspace" })
hl.gesture({ fingers = 4, direction = "left",        action = function() hl.dispatch(hl.dsp.window.cycle_next()) end })
hl.gesture({ fingers = 4, direction = "right",       action = function() hl.dispatch(hl.dsp.window.cycle_next({ next = false })) end })

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/ for more
hl.device({
    name                = "satechi-st-ucsw3m",
    kb_layout           = "us",
    kb_variant          = "intl",
    kb_model            = "pc104",
    numlock_by_default  = true,
})

hl.device({
    name       = "dell-technologies-keyboard",
    kb_layout  = "br",
    kb_variant = "abnt2",
})

-- virtual keyboard created by keyd to remap that hideous Copilot key
hl.device({
    name       = "keyd-virtual-keyboard",
    kb_layout  = "br",
    kb_variant = "abnt2",
})

-----------------
---- KEYBINDINGS ----
-----------------

-- See https://wiki.hypr.land/configuring/core/binds/
local mainMod = "SUPER"

-- -----------------------------------------------------------------
-- General hotkeys (migrated from sxhkd)
-- -----------------------------------------------------------------

-- Terminal
hl.bind(mainMod .. " + Return",   hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + KP_Enter", hl.dsp.exec_cmd(terminal))

-- Program launcher
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd("wofi --show drun"))

-- Lock screen
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("playerctl -a pause; " .. locker))

-- System settings shortcuts
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("pavucontrol"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("wdisplays"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("blueman-manager"))
hl.bind(mainMod .. " + K", hl.dsp.exec_cmd("keepassxc"))

-- Application shortcuts (F-keys)
hl.bind(mainMod .. " + F1",  hl.dsp.exec_cmd("Telegram"))
hl.bind(mainMod .. " + F7",  hl.dsp.exec_cmd("zotero"))
hl.bind(mainMod .. " + F8",  hl.dsp.exec_cmd("discord"))
hl.bind(mainMod .. " + F9",  hl.dsp.exec_cmd("obsidian"))
hl.bind(mainMod .. " + F10", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + F11", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + F12", hl.dsp.exec_cmd("code"))

-- Hardware keys for apps
hl.bind("XF86HomePage",   hl.dsp.exec_cmd(browser))
hl.bind("XF86Calculator", hl.dsp.exec_cmd("speedcrunch"))

-- Screenshots with hyprshot
-- whole screen - save
hl.bind("Print",      hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m output -o " .. scrotDir))
hl.bind("XF86Eject",  hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m output "    .. scrotDir))
-- whole screen - clipboard
hl.bind(mainMod .. " + Print",     hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m output -o " .. scrotDir .. " --clipboard-only"))
hl.bind(mainMod .. " + XF86Eject", hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m output "    .. scrotDir .. " --clipboard-only"))

-- active - save
hl.bind("ALT + Print",     hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m active -o " .. scrotDir))
hl.bind("ALT + XF86Eject", hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m active "    .. scrotDir))
-- active - clipboard
hl.bind(mainMod .. " + ALT + Print",     hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m active -o " .. scrotDir .. " --clipboard-only"))
hl.bind(mainMod .. " + ALT + XF86Eject", hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m active "    .. scrotDir .. " --clipboard-only"))

-- region - save
hl.bind("CTRL + Print",     hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m region -o " .. scrotDir))
hl.bind("CTRL + XF86Eject", hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m region "    .. scrotDir))
-- region - clipboard
hl.bind(mainMod .. " + CTRL + Print",     hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m region -o " .. scrotDir .. " --clipboard-only"))
hl.bind(mainMod .. " + CTRL + XF86Eject", hl.dsp.exec_cmd("mkdir -p " .. scrotDir .. " && hyprshot -m region "    .. scrotDir .. " --clipboard-only"))

-- -----------------------------------------------------------------
-- Window management
-- -----------------------------------------------------------------

-- Close/kill window
hl.bind(mainMod .. " + BackSpace", hl.dsp.window.close())
hl.bind(mainMod .. " + W",         hl.dsp.window.close())
hl.bind(mainMod .. " + Q",         hl.dsp.window.close())

-- Toggle fullscreen
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle", mode = "fullscreen" }))
hl.bind(mainMod .. " + T", hl.dsp.window.fullscreen({ action = "toggle", mode = "fullscreen" }))

-- Toggle floating
hl.bind(mainMod .. " + CTRL + space", hl.dsp.window.float({ action = "toggle" }))

-- Toggle monocle-like (maximize single window)
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ action = "toggle", mode = "maximized" }))

-- Dwindle layout controls
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
-- hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))

-- -----------------------------------------------------------------
-- Focus/Navigation
-- -----------------------------------------------------------------

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Move/swap windows in direction
hl.bind(mainMod .. " + CTRL + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + down",  hl.dsp.window.move({ direction = "down" }))

-- Cycle focus through windows
hl.bind(mainMod .. " + Tab",         hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.window.cycle_next({ next = false }))

-- Navigate to previous/next workspace
hl.bind(mainMod .. " + bracketleft",  hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + bracketright", hl.dsp.focus({ workspace = "e+1" }))

-- Move window to previous/next workspace and follow
hl.bind(mainMod .. " + CTRL + bracketleft",  hl.dsp.window.move({ workspace = "e-1", follow = true }))
hl.bind(mainMod .. " + CTRL + bracketright", hl.dsp.window.move({ workspace = "e+1", follow = true }))

-- Rotate layout
hl.bind(mainMod .. " + CTRL + D", hl.dsp.layout("orientationnext"))
hl.bind(mainMod .. " + CTRL + A", hl.dsp.layout("orientationprev"))

-- -----------------------------------------------------------------
-- Workspaces
-- -----------------------------------------------------------------

hl.workspace_rule({ workspace = "1", monitor = "eDP-1",    default = true })
hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1", default = true })
hl.workspace_rule({ workspace = "3", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "4", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "6", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "7", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "8", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "9", monitor = "HDMI-A-1" })

-- Switch workspaces with mainMod + [1-9]
-- Move window to workspace (without following) with mainMod + CTRL + [1-9]
-- Move window to workspace and follow with mainMod + SHIFT + [1-9]
for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + CTRL + " .. i,  hl.dsp.window.move({ workspace = i, follow = false }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i, follow = true }))
end

-- Special workspace (scratchpad)
-- hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
-- hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- -----------------------------------------------------------------
-- System
-- -----------------------------------------------------------------

-- System menu (power/logout)
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("$XDG_CONFIG_HOME/scripts/system_menu.sh"))

-- Reload Hyprland config (no need for explicit reload, but can force)
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd('hyprctl reload && notify-send "Hyprland config reloaded"'))

-- -----------------------------------------------------------------
-- Mouse bindings
-- -----------------------------------------------------------------

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- -----------------------------------------------------------------
-- Media keys
-- -----------------------------------------------------------------

-- Volume control
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 10%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 10%-"),       { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),      { locked = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),    { locked = true })

-- Brightness control
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 10%-"), { locked = true, repeating = true })

-- Media player controls (requires playerctl)
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/rules/window-rules/ for more
-- See https://wiki.hypr.land/configuring/core/rules/workspace-rules/ for workspace rules

-- Example windowrules that are useful

hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",

    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})
