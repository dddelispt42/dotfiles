-- Input (hyprland.conf: lines 53-67)
-- See https://wiki.hypr.land/configuring/core/config-options/ and
--     https://wiki.hypr.land/configuring/core/devices/

hl.config({
    input = {
        kb_layout = "pt",
        kb_variant = "",
        kb_model = "latin1",
        kb_options = "compose:rwin",
        kb_rules = "",

        follow_mouse = 1,

        touchpad = {
            natural_scroll = false,
        },

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
    },
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/
-- hl.device({
--     name = "epic-mouse-v1",
--     sensitivity = -0.5,
-- })
