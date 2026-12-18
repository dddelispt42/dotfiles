-- Keybindings and submaps (hyprland.conf: lines 186-330)
-- See https://wiki.hypr.land/configuring/core/binds/ and
--     https://wiki.hypr.land/configuring/core/binds/submaps/
--
-- Key strings keep the conf syntax: "SUPER + SHIFT + Q", "Print", "mouse:272".
-- Options that conf expressed as `bindl/bindre/bindm/binde/bindr` style variants
-- are plain flags in the options table: repeating, locked, release, mouse.

---------------------
---- MY PROGRAMS ----
---------------------

local term = "ghostty" -- $term
-- local term = "st"
-- local term = "foot"
-- local term = "wezterm"

local locker = "hyprlock" -- $locker
-- local locker = "swaylock -f -e -l -L -s fill -i " .. wallpaper

-- $suspend_and_lock (only referenced by commented binds below)
-- local suspend_and_lock = "swaylock && sleep 2 && systemctl suspend"

local mainMod = "SUPER"

---------------------
---- KEY NAMES -----
---------------------
-- Lua resolves key names with xkb_keysym_from_name(CASE_INSENSITIVE), the same
-- call conf mode ends up using. That is stricter than it looks: several X11
-- names are NOT keysyms and silently resolve to XKB_KEY_NoSymbol, which makes
-- the bind never fire:
--
--   "Decimal"   -> NoSymbol      (the keysym is KP_Decimal)
--   "SUPER"     -> NoSymbol      (a modifier, not a key)
--
-- On this keymap (pt, latin1 model) the keypad decimal key (<KPDL>, evdev
-- keycode 91) emits KP_Delete at level 0 and only KP_Decimal with AltGr/level3.
-- Binding KP_Decimal would therefore need AltGr, and KP_Delete would also eat
-- the real Delete key. `code:<n>` matches the physical key instead: it is
-- resolved by CResolver::resolveKeycode() as a raw keycode and matched through
-- SKeycodePattern, independent of layout and modifiers.
--
-- So: prefer keysym names you have verified (see _hypr-migration/validate_lua.lua,
-- which resolves every key through libxkbcommon), and use code:N for keys whose
-- keysym depends on the layout.
local KP_DECIMAL = "code:91" -- keypad decimal (<KPDL> = evdev keycode 91)

----------------
---- BINDS ----
----------------

-- conf line 189
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(term))
-- conf line 190
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- conf: # bind = $mainMod SHIFT, Q, exit,
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("exit_menu"))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("thunar"))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
-- conf: # bind = $mainMod SHIFT, F, fakefullscreen,
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("rofi -show combi"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("bluetooth_menu"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("term_menu"))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(term .. " -e btop"))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.exec_cmd(term .. " -e htop"))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd(term .. " -e lf"))
-- conf: # bind = $mainMod SHIFT, L, exec, swaylock
-- ($locker is defined above but, as in the conf, never referenced.)
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("waylock"))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(term .. " -e news"))
hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd(term .. " -e ytfzf -tfs"))
hl.bind(mainMod .. " + R", hl.dsp.reload_config())
local KP_DECIMAL = "code:91" -- keypad decimal (<KPDL> = evdev keycode 91)
hl.bind(mainMod .. " + " .. KP_DECIMAL, hl.dsp.exec_cmd("rofimenu"))
-- hl.bind(mainMod .. " + Decimal", hl.dsp.exec_cmd("rofimenu"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("rofi-pass"))

-- Screenshots. `grim -g "$(slurp)"` is still evaluated by /bin/sh.
hl.bind("Print", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | swappy -f -]]))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd([[grim - | swappy -f -]]))
hl.bind(
    "ALT + Print",
    hl.dsp.exec_cmd(
        [[hyprctl -j activewindow | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"' | grim -g - | swappy -f -]]
    )
)

-- conf: bind=SUPER,P,pin
-- In conf mode `pin` calls Actions::pseudoWindow (pseudotiling). The Lua name for
-- that is hl.dsp.window.pseudo(); hl.dsp.window.pin is the visual pinning of
-- floating windows, which this key never did.
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind("SUPER + SHIFT + SPACE", hl.dsp.group.toggle())
-- hl.bind("SUPER + j", hl.dsp.group.active({ forward = true }))
-- hl.bind("SUPER + k", hl.dsp.group.active({ forward = false }))

-------------------
---- SUBMAPS ----
-------------------

-- conf lines 220-233: SUPER,M -> position
-- moveactive/resizeactive are replaced by hl.dsp.window.move / window.resize with
-- explicit deltas or relative percentage sizes.
hl.bind(mainMod .. " + M", hl.dsp.submap("position"))

hl.define_submap("position", function()
    hl.bind("h", hl.dsp.window.move({ x = -20, y = 0, relative = true }))
    hl.bind("j", hl.dsp.window.move({ x = 0, y = 20, relative = true }))
    hl.bind("k", hl.dsp.window.move({ x = 0, y = -20, relative = true }))
    hl.bind("l", hl.dsp.window.move({ x = 20, y = 0, relative = true }))

    -- resizeactive,-10% -10% / 10% 10%
    hl.bind("minus", hl.dsp.window.resize({ x = -10, y = -10, relative = true }))
    hl.bind("plus", hl.dsp.window.resize({ x = 10, y = 10, relative = true }))

    hl.bind("SHIFT + h", hl.dsp.window.resize({ x = -20, y = 0, relative = true }))
    hl.bind("SHIFT + j", hl.dsp.window.resize({ x = 0, y = -20, relative = true }))
    hl.bind("SHIFT + k", hl.dsp.window.resize({ x = 0, y = 20, relative = true }))
    hl.bind("SHIFT + l", hl.dsp.window.resize({ x = 20, y = 0, relative = true }))

    hl.bind("Escape", hl.dsp.submap("reset"))
end)

-- TODO: add submap for monitors, moving, layouts
-- TODO: zmk macros to config

-- conf lines 237-250: SUPER,O -> opacity (active window alpha)
-- opacity.sh only wrapped `hyprctl setprop`; hl.dsp.window.set_prop takes the same
-- "prop value" strings, but with an empty target it acts on the active window.
hl.bind(mainMod .. " + O", hl.dsp.submap("opacity"))

hl.define_submap("opacity", function()
    for i = 1, 9 do
        hl.bind(tostring(i), hl.dsp.window.set_prop({ prop = "alpha", value = string.format("0.%d", i) }))
    end
    hl.bind("0", hl.dsp.window.set_prop({ prop = "alpha", value = "1" }))
    hl.bind("Escape", hl.dsp.submap("reset"))
end)

-- conf lines 251-264: SUPER,I -> inactive-window alpha
hl.bind(mainMod .. " + I", hl.dsp.submap("opacityinactive"))

hl.define_submap("opacityinactive", function()
    -- opacity.sh alphainactive <v> -> `hyprctl setprop address:<w> alphainactive <v>`
    for i = 1, 9 do
        hl.bind(tostring(i), hl.dsp.window.set_prop({ prop = "alphainactive", value = string.format("0.%d", i) }))
    end
    hl.bind("0", hl.dsp.window.set_prop({ prop = "alphainactive", value = "1" }))
    hl.bind("Escape", hl.dsp.submap("reset"))
end)

----------------------
---- MASTER LAYOUT ----
----------------------

-- conf lines 268-275
hl.bind(mainMod .. " + k", hl.dsp.layout("cycleprev"))
hl.bind(mainMod .. " + j", hl.dsp.layout("cyclenext"))
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.layout("swapprev"))
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.layout("swapnext"))
hl.bind(mainMod .. " + plus", hl.dsp.layout("addmaster"))
hl.bind(mainMod .. " + minus", hl.dsp.layout("removemaster"))
hl.bind(mainMod .. " + ALT + k", hl.dsp.layout("orientationprev"))
hl.bind(mainMod .. " + ALT + j", hl.dsp.layout("orientationnext"))

----------------
---- FOCUS ----
----------------

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Move current workspace to a monitor
hl.bind(mainMod .. " + CTRL + 1", hl.dsp.workspace.move({ monitor = "eDP-1" }))
hl.bind(mainMod .. " + CTRL + 2", hl.dsp.workspace.move({ monitor = "DP-2" }))

------------------
---- WORKSPACES ----
------------------

-- Switch workspaces with mainMod + [0-9]; 0 maps to workspace 10.
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
end

-- Move the active window to a workspace with mainMod + SHIFT + [0-9].
-- movetoworkspacesilent = follow the window? No -> silent ("follow = false").
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

---------------
---- MEDIA ----
---------------

-- bind = , KEY, exec, CMD  ->  no modifier, so the plain key string.
-- conf: # bind = , XF86AudioRaiseVolume, exec, pactl set-sink-volume @DEFAULT_SINK@ +5%
-- conf: # bind = , XF86AudioLowerVolume, exec, pactl set-sink-volume @DEFAULT_SINK@ -5%
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
-- conf: # bind = , XF86AudioMute, exec, pactl set-sink-mute @DEFAULT_SINK@ toggle
-- conf: # bind = , XF86AudioMicMute, exec, pactl set-source-mute @DEFAULT_SOURCE@ toggle
-- conf: # bind = , XF86MonBrightnessDown, exec, light -U 5
-- conf: # bind = , XF86MonBrightnessUp, exec, light -A 5
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 10%-"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +10%"))
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"))
hl.bind("XF86audiostop", hl.dsp.exec_cmd("playerctl stop"))
