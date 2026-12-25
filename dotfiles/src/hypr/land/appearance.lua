hl.config({
    general = {
        allow_tearing = false,
        border_size = 2,
        extend_border_grab_area = 10,
        float_gaps = 5,
        gaps_in = 5,
        gaps_out = 5,
        gaps_workspaces = 0,
        hover_icon_on_border = true,
        layout = "dwindle",
        locale = "en_US",
        modal_parent_blocking = true,
        no_focus_fallback = false,
        resize_corner = 0,
        resize_on_border = true,
        col = {
            active_border = "#00AEFFFF",
            inactive_border = "#00AEFF55"
        },
        snap = {
            enabled = true,
            border_overlap = false,
            respect_gaps = true,
            monitor_gap = 10,
            window_gap = 10
        },
    },
    decoration = {
        active_opacity = 1.0,
        border_part_of_window = true,
        dim_around = 0.2,
        dim_inactive = true,
        dim_modal = true,
        dim_special = 0.2,
        dim_strength = 0.2,
        fullscreen_opacity = 1.0,
        inactive_opacity = 0.9,
        rounding = 5,
        rounding_power = 4,
        screen_shader = "",
        blur = {
            enabled = true,
            brightness = 1.0,
            contrast = 1.0,
            ignore_opacity = true,
            input_methods = true,
            input_methods_ignorealpha = 0.1,
            new_optimizations = true,
            noise = 0.0,
            passes = 2,
            popups = true,
            popups_ignorealpha = 0.1,
            proportional = true,
            size = 5,
            variant = "kawase",
            vibrancy = 0.0,
            vibrancy_darkness = 0.0,
            xray = false
        },
        shadow = {
            enabled = true,
            color = "#1A1A1AEE",
            color_inactive = "#1A1A1AEE",
            offset = { 0, 0 },
            range = 5,
            render_power = 2,
            scale = 1.0,
            sharp = false
        },
        glow = {
            enabled = false,
        },
        motion_blur = {
            enabled = false,
        },
        wobble = {
            enabled = false,
        },
    },
    animations = {
        enabled = true,
        workspace_wraparound = false
    },
    group = {
        auto_group = true,
        drag_into_group = 1,
        focus_removed_window = true,
        group_on_movetoworkspace = false,
        insert_after_current = true,
        merge_floated_into_tiled_on_groupbar = false,
        merge_groups_on_drag = true,
        merge_groups_on_groupbar = true,
        groupbar = {
            enabled = true,
            blur = true,
            disable_when_only = false,
            indicator_gap = 0,
            gaps_in = 2,
            gaps_out = 5,
            height = 2,
            indicator_height = 4,
            render_titles = false,
        },
    },
    misc = {
        close_special_on_empty = true
    },
    render = {
        new_render_scheduling = true,
        use_shader_blur_blend = false
    }
})

-- animations
hl.curve("fast_spatial", { type = "spring", mass = 1, stiffness = 800, damping = 33.94 })
hl.curve("fast_effects", { type = "spring", mass = 1, stiffness = 3800, damping = 123.29 })
hl.curve("spacial", { type = "spring", mass = 1, stiffness = 380, damping = 31.24 })
hl.curve("effects", { type = "spring", mass = 1, stiffness = 1600, damping = 80.0 })
hl.curve("slow_spatial", { type = "spring", mass = 1, stiffness = 200, damping = 22.63 })
hl.curve("slow_effects", { type = "spring", mass = 1, stiffness = 800, damping = 33.94 })

hl.animation({ leaf = "windows", enabled = true, speed = 1, spring = "effects", style = "popin 80%" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 1, spring = "fast_effects", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 1, spring = "fast_effects", style = "popin 80%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 1, spring = "spacial" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1, spring = "spacial", style = "slidefade 10%" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1, spring = "spacial", style = "slidefade 10%" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1, spring = "spacial", style = "slidefade 10%" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 1, spring = "spacial", style = "slidefadevert 10%"})
hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 1, spring = "spacial", style = "slidefadevert 10%"})
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 1, spring = "spacial", style = "slidefadevert 10%"})
hl.animation({ leaf = "layers", enabled = true, speed = 1, spring = "effects", style = "slide bottom" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 1, spring = "fast_effects", style = "slide bottom" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1, spring = "fast_effects", style = "slide bottom" })
hl.animation({ leaf = "fade", enabled = true, speed = 1, spring = "fast_effects" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1, spring = "fast_effects" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1, spring = "fast_effects" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 1, spring = "fast_effects" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 1, spring = "fast_effects" })
