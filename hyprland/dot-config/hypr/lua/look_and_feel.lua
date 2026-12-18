-- Look and feel: general, layouts, decoration, animations, gestures, misc
-- (hyprland.conf: lines 69-156, plus the Catppuccin palette from mocha.conf)
-- See https://wiki.hypr.land/configuring/core/config-options/

hl.config({
    -- conf line 70
    ecosystem = {
        no_update_news = true,
    },

    -- conf lines 72-87
    general = {
        gaps_in = 2,
        gaps_out = 4,
        border_size = 3,

        -- conf: col.active_border = rgba(33ff2222) rgba(00ff99ee) 45deg
        -- Gradient strings are parsed by the same ParserUtils::parseColor as in
        -- conf (rgb/rgba()/hex all accepted); the angle is in degrees.
        col = {
            active_border = { colors = { "rgba(33ff2222)", "rgba(00ff99ee)" }, angle = 45 },
            -- conf: col.inactive_border = rgba(595959aa)
            inactive_border = "rgba(595959aa)",
        },

        -- conf: # cursor_inactive_timeout = 10
        -- conf: # cursor_inactive_timeout = 0
        resize_on_border = true,

        -- conf: # layout = dwindle
        layout = "master",
    },

    -- conf lines 89-93
    dwindle = {
        -- pseudotile = true -- master switch for pseudotiling. Enabling is bound to mainMod + P in the keybinds below
        -- preserve_split = true -- you probably want this
    },

    -- conf lines 95-104
    master = {
        -- new_is_master = true,
        new_on_top = true,
        orientation = "left",
        -- inherit_fullscreen = true,
        -- allow_small_split = true,
        special_scale_factor = 0.7,
        mfact = 0.6,
    },

    -- conf lines 107-124
    decoration = {
        rounding = 3,
        -- blur = true
        -- blur_size = 3
        -- blur_passes = 1
        -- blur_new_optimizations = true
        fullscreen_opacity = 1,
        active_opacity = 1,
        inactive_opacity = 1,
        dim_inactive = true,
        dim_strength = 0.3,
        -- drop_shadow = true
        -- shadow_range = 4
        -- shadow_render_power = 3
        -- col.shadow = rgba(1a1a1aee)
    },

    -- conf lines 126-139
    animations = {
        enabled = true,
    },

    -- conf lines 141-145 (empty)
    gestures = {
        -- workspace_swipe = true
        -- workspace_swipe_fingers = 3
    },

    -- conf lines 153-156
    misc = {
        disable_hyprland_logo = true,
        -- no_direct_scanout = true
    },
})

-- conf lines 131-138: bezier + animation list.
-- `default` and `linear` curves are built into Hyprland (hyprutils registers
-- them), exactly like in conf mode.
hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 7, bezier = "myBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })

-- Catppuccin palette. In conf mode this was `source = ~/.config/hypr/mocha.conf`,
-- which only defined `$rosewater` … `$crust` variables; nothing in
-- hyprland.conf actually referenced them. Lua has no `$var` text substitution,
-- so the palette becomes plain data (meant for window rules, Lua-based bars,
-- etc.):
--
--   local mocha = require("lua.mocha")
--   local active = mocha.rgba.mauve          -- "rgba(cba6f7)"        (opaque, as in mocha.conf)
--   local accent = mocha.rgba_alpha.blue     -- "rgba(89b4faff)"      (with alpha for gradient strings)
--   local hex    = mocha.hex.mauve           -- "cba6f7"             (no wrapper, e.g. for non-Hyprland tools)
local mocha = require("lua.mocha")

return {
    palette = mocha,
}
