-- Catppuccin Mocha palette — Lua form of mocha.conf.
--
-- mocha.conf defined `$rosewater = rgb(f5e0dc)` … `$crust = rgb(11111b)` (26 colours, each
-- with an unused `$xxAlpha` companion). Those were hyprland.conf variables and nothing
-- consumed them, so this module only exposes the same 26 colours as data.
--
--   local mocha = require("lua.mocha")
--
--   mocha.rgba.mauve         -> "rgba(cba6f7)"     the string mocha.conf expanded to
--   mocha.rgba_alpha.mauve   -> "rgba(cba6f7ff)"   for gradients (green/blue would otherwise lack alpha)
--   mocha.hex.mauve          -> "cba6f7"
--   mocha.name               -> "Catppuccin Mocha"

local M = {
    name = "Catppuccin Mocha",

    rgba = {
        rosewater    = "rgba(f5e0dc)",
        flamingo     = "rgba(f2cdcd)",
        pink         = "rgba(f5c2e7)",
        mauve        = "rgba(cba6f7)",
        red          = "rgba(f38ba8)",
        maroon       = "rgba(eba0ac)",
        peach        = "rgba(fab387)",
        yellow       = "rgba(f9e2af)",
        green        = "rgba(a6e3a1)",
        teal         = "rgba(94e2d5)",
        sky          = "rgba(89dceb)",
        sapphire     = "rgba(74c7ec)",
        blue         = "rgba(89b4fa)",
        lavender     = "rgba(b4befe)",
        text         = "rgba(cdd6f4)",
        subtext1     = "rgba(bac2de)",
        subtext0     = "rgba(a6adc8)",
        overlay2     = "rgba(9399b2)",
        overlay1     = "rgba(7f849c)",
        overlay0     = "rgba(6c7086)",
        surface2     = "rgba(585b70)",
        surface1     = "rgba(45475a)",
        surface0     = "rgba(313244)",
        base         = "rgba(1e1e2e)",
        mantle       = "rgba(181825)",
        crust        = "rgba(11111b)",
    },

    -- Same colours with an explicit opaque alpha (8-char rgba).
    rgba_alpha = {
        rosewater    = "rgba(f5e0dcff)",
        flamingo     = "rgba(f2cdcdff)",
        pink         = "rgba(f5c2e7ff)",
        mauve        = "rgba(cba6f7ff)",
        red          = "rgba(f38ba8ff)",
        maroon       = "rgba(eba0acff)",
        peach        = "rgba(fab387ff)",
        yellow       = "rgba(f9e2afff)",
        green        = "rgba(a6e3a1ff)",
        teal         = "rgba(94e2d5ff)",
        sky          = "rgba(89dcebff)",
        sapphire     = "rgba(74c7ecff)",
        blue         = "rgba(89b4faff)",
        lavender     = "rgba(b4befeff)",
        text         = "rgba(cdd6f4ff)",
        subtext1     = "rgba(bac2deff)",
        subtext0     = "rgba(a6adc8ff)",
        overlay2     = "rgba(9399b2ff)",
        overlay1     = "rgba(7f849cff)",
        overlay0     = "rgba(6c7086ff)",
        surface2     = "rgba(585b70ff)",
        surface1     = "rgba(45475aff)",
        surface0     = "rgba(313244ff)",
        base         = "rgba(1e1e2eff)",
        mantle       = "rgba(181825ff)",
        crust        = "rgba(11111bff)",
    },

    -- Bare hex, no wrapper (match mocha.conf's $xxAlpha values; prepend "#" where needed)
    hex = {
        rosewater    = "f5e0dc",
        flamingo     = "f2cdcd",
        pink         = "f5c2e7",
        mauve        = "cba6f7",
        red          = "f38ba8",
        maroon       = "eba0ac",
        peach        = "fab387",
        yellow       = "f9e2af",
        green        = "a6e3a1",
        teal         = "94e2d5",
        sky          = "89dceb",
        sapphire     = "74c7ec",
        blue         = "89b4fa",
        lavender     = "b4befe",
        text         = "cdd6f4",
        subtext1     = "bac2de",
        subtext0     = "a6adc8",
        overlay2     = "9399b2",
        overlay1     = "7f849c",
        overlay0     = "6c7086",
        surface2     = "585b70",
        surface1     = "45475a",
        surface0     = "313244",
        base         = "1e1e2e",
        mantle       = "181825",
        crust        = "11111b",
    },
}

return M
