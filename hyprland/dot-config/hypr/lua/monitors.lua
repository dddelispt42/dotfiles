-- Monitors (hyprland.conf: lines 7-8)
-- See https://wiki.hypr.land/configuring/core/monitors/
--
-- conf:  monitor=eDP-1,1920x1080@60,0x0,1
-- conf:  monitor=DP-2,3840x2160@30,0x-2160,1
--
-- The whole string after `output` is parsed by the same CMonitorRuleParser the
-- conf parser uses, so mode/position/scale keep their conf grammar. Only the
-- "output" selector itself is passed through Lua.

hl.monitor({
    output = "eDP-1",
    mode = "1920x1080@60",
    position = "0x0",
    scale = 1,
})

hl.monitor({
    output = "DP-2",
    mode = "3840x2160@30",
    position = "0x-2160",
    scale = 1,
})
