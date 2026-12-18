-- Environment variables (hyprland.conf: lines 13-15, 50)
-- See https://wiki.hypr.land/configuring/core/environment-variables/
--
--   env = XDG_CURRENT_DESKTOP, Hyprland
--   env = XDG_SESSION_TYPE, wayland
--   env = XDG_SESSION_DESKTOP, Hyprland
--   env = XCURSOR_SIZE,30

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Some default env vars.
-- hl.env("XCURSOR_SIZE", "14")
hl.env("XCURSOR_SIZE", "30")
