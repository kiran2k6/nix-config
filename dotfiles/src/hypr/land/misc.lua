-- events
-- hl.on("hyprland.start", function () 
--   hl.exec_cmd(terminal)
--   hl.exec_cmd("nm-applet")
--   hl.exec_cmd("waybar & hyprpaper & firefox")
-- end)

-- environment variables
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic")
hl.env("XCURSOR_THEME", "Bibata-Modern-Classic")

-- gestures
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- window rules
hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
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

hl.window_rule({
    name = "kitty-is-already-translucent-so-we-force-100-opacity",
    match = {
        class = "kitty",
    },
    opacity = "1.0 1.0 1.0",
})

-- layer rules
hl.layer_rule({
    name = "no-animation-on-screenshot-overlay",
    match = {
        namespace = "hyprscreenshot",
    },
    no_anim = true,
})
hl.layer_rule({
    name = "blur-waybar",
    match = {
        namespace = "waybar",
    },
    no_anim = true,
    blur = true,
    ignore_alpha = 0.5, -- quite a high ignore alpha, because the bar is most definitely not less than 50% in opacity under any case
})
