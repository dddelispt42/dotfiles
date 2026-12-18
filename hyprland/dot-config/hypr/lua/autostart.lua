-- Autostart (hyprland.conf: lines 16-32 and 177-183)
-- See https://wiki.hypr.land/configuring/core/autostart/
--
-- There is no `exec-once` in Lua; the replacement is the `hyprland.start`
-- event. It fires once per Hyprland start — but it *does* fire again after a
-- `hyprctl reload`, exactly like `exec-once` lines are re-run on reload in the
-- conf config. Keep the handlers idempotent either way.
--
-- hl.exec_cmd() spawns asynchronously itself, so the `& disown` suffixes from
-- the conf file are dropped (the executor never waits on its children).
-- Commands still run through `/bin/sh -c`, so pipes and shell syntax work.

hl.on("hyprland.start", function()
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("~/.config/hypr/xdg-portal-hyprland")

    -- hl.exec_cmd("~/.config/hypr/idle.sh & disown")
    hl.exec_cmd("~/.config/hypr/battery_notif.sh")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("~/.config/dunst/launch.sh")
    hl.exec_cmd("ntfy subscribe --from-config")
    hl.exec_cmd("waybar")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("handy")
    hl.exec_cmd("fcitx5")
    hl.exec_cmd("zmkbatx")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("gammastep")

    -- conf had `exec xrdb -load ~/.Xresources`: exec-once runs the command via
    -- /bin/sh, so `exec` atomically replaced the shell. Same thing here.
    hl.exec_cmd("exec xrdb -load ~/.Xresources")
    hl.exec_cmd("ibus start --type wayland")

    -- Applications
    hl.exec_cmd("ghostty") -- $term
    hl.exec_cmd("librewolf")
    -- hl.exec_cmd("qutebrowser")
    -- hl.exec_cmd("brave")
    hl.exec_cmd("signal-desktop")
    hl.exec_cmd("thunderbird")
    hl.exec_cmd("~/.config/hypr/cleanup_after_start.sh")
end)
