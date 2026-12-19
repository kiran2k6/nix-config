hl.monitor({
    output   = "",
    mode     = "1920x1080@60.001",
    position = "0x0",
    scale    = "1",
})

hl.config({
    input = {
        accel_profile = "flat",
        emulate_discrete_scroll = 1,
        float_switch_override_focus = 0,
        focus_on_close = 0,
        follow_mouse = 1,
        follow_mouse_shrink = 0,
        follow_mouse_threshold = 0.0,
        force_no_accel = false,
        left_handed = false,
        mouse_refocus = true,
        natural_scroll = false,
        numlock_by_default = true,
        repeat_delay = 500,
        repeat_rate = 30,
        special_fallthrough = false,
        touchpad = {
            clickfinger_behavior = false,
            disable_while_typing = false,
            natural_scroll = true,
        },
    },
})
