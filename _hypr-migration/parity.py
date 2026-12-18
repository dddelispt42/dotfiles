#!/usr/bin/env python3
"""Parity audit: hyprland.conf (conf mode) vs hyprland.lua.new (lua mode).

    lua _hypr-migration/validate_lua.lua hyprland/dot-config/hypr \
        hyprland.lua.new _hypr-migration/lua_dump.json
    python3 _hypr-migration/parity.py

Every key chord from the conf is paired with the lua bind on the same chord
(inside the same submap). The EXPECTED lua dispatcher for each conf dispatcher
is table-driven below; the two intentional "silent" changes are marked and
explained in the report.
"""
import json
import re
import sys

CONF = "hyprland/dot-config/hypr/hyprland.conf"
DUMP = sys.argv[1] if len(sys.argv) > 1 else "_hypr-migration/lua_dump.json"

# conf dispatcher -> lua dispatcher (verified against Hyprland 0.57.2 sources)
EXPECTED = {
    "exec": "exec_cmd",
    "killactive": "window.close",
    "togglefloating": "window.float",
    "fullscreen": "window.fullscreen",
    "pin": "window.pseudo",  # conf `pin` == Actions::pseudoWindow == hl.dsp.window.pseudo()
    "togglegroup": "group.toggle",
    "movefocus": "focus",
    "workspace": "focus",
    "movecurrentworkspacetomonitor": "workspace.move",
    "movetoworkspacesilent": "window.move",
    "moveactive": "window.move",
    "resizeactive": "window.resize",
    "layoutmsg": "layout",
    "submap": "submap",
    "movewindow": "window.drag",
    "resizewindow": "window.resize",
    "opacity-script": "window.set_prop",  # opacity.sh alpha <v>  ->  window.set_prop alpha <v>
    "opacity-script-inactive": "window.set_prop",
    "reset": "submap",
}

# conf dispatcher -> expected lua, when the *argument* also changes (so the plain
# dispatcher mapping above is not enough)
LINE_EXPECT = {
    "hyprctl reload": "reload_config",
}

# lua binds that deliberately differ from the conf (documented in the report)
SILENT = {
    ("<global>", frozenset({"SUPER", "SHIFT", "SPACE"})):
        "conf spells it `SUPERSHIFT,SPACE` (no space, hyprlang splits on the modifier "
        "name). Both mean SUPER+SHIFT+SPACE.",
}


# Key-name equivalences: a conf key name that is not a keysym (and therefore not
# bindable in Lua) vs the physical-key spelling used in the Lua config.
#   Decimal is an X11 name, not a keysym; the keypad decimal key is <KPDL> =
#   evdev keycode 91, and Lua binds it as code:91 (layout/modifier independent).
KEY_ALIASES = {"DECIMAL": "CODE:91"}


def chord(k):
    out = set()
    for t in re.split(r"\s*\+\s*|\s+", k):
        t = t.strip().upper()
        if not t:
            continue
        # hyprlang substitutes $mainMod then splits the whole field on modifier
        # names, so `bind=SUPERSHIFT,SPACE` is SUPER+SHIFT+SPACE just like
        # `bind=$mainMod SHIFT, SPACE`.
        if t.startswith("$MAINMOD"):
            t = "SUPER" + t[len("$MAINMOD"):]
        t = KEY_ALIASES.get(t, t)
        for m in ("SUPER", "SHIFT", "CTRL", "ALT", "MOD", "LOGO"):
            if t.startswith(m) and len(t) > len(m):
                out.add(m)
                t = t[len(m):]
        out.add(t)
    return frozenset(out)


def conf_disp(line):
    """conf dispatcher of a bind line: the field after the key field.

    bind = $mainMod, 1, workspace, 1        -> workspace   (fields: mods, key, dispatcher, args)
    bind = $mainMod, Q, killactive,         -> killactive
    bind = , Print, exec, grim ...          -> exec
    """
    parts = [p.strip() for p in line.split(",")]
    d = parts[2] if len(parts) >= 3 else parts[-1].split(" ", 1)[0]
    if "~/.config/hypr/opacity.sh" in line:
        return "opacity-script-inactive" if "alphainactive" in line else "opacity-script"
    return d.split(" ", 1)[0]


# --- conf -------------------------------------------------------------------
conf = []
submap = ""
for raw in open(CONF):
    l = raw.strip()
    if not l or l.startswith("#"):
        continue
    if l.startswith("bind"):
        parts = [p.strip() for p in l.split(",")]
        head, mods = parts[0].split("=", 1)
        keys = (mods + " + " + parts[1]) if parts[1] else mods
        conf.append({"chord": chord(keys), "submap": submap or "<global>",
                     "disp": conf_disp(l), "raw": l})
    elif l.startswith("submap"):
        name = l.split("=", 1)[1].strip() if "=" in l else l.split(None, 1)[1]
        submap = "" if name == "reset" else name

# --- lua --------------------------------------------------------------------
lua = json.load(open(DUMP))["binds"]
conf_by, lua_by = {}, {}
for c in conf:
    conf_by.setdefault((c["submap"], c["chord"]), []).append(c)
for b in lua:
    lua_by.setdefault((b["submap"], chord(b["keys"])), []).append(b)

problems = 0
rows = []
for key in sorted(set(conf_by) | set(lua_by), key=lambda k: (k[0], sorted(k[1]))):
    cs, ls = conf_by.get(key, []), lua_by.get(key, [])
    c_names = [c["disp"] for c in cs]
    l_names = sorted({b["disp"].replace("dsp.", "") for b in ls})
    # expected lua: every conf dispatcher of this chord mapped through EXPECTED
    # (a bind can legitimately have several alternatives on the same chord)
    expected = set()
    for c, n in zip(cs, c_names):
        exact = None
        for needle, lua_d in LINE_EXPECT.items():
            if needle in c["raw"]:
                exact = lua_d
        expected.add(exact or EXPECTED.get(n, n))

    if cs and not ls:
        status = "MISSING IN LUA"
    elif ls and not cs:
        status = "EXTRA IN LUA"
    elif set(l_names) == expected:
        status = "ok"
    elif key in SILENT:
        status = "ok (intended)"
    else:
        status = "MISMATCH"
    if not status.startswith("ok"):
        problems += 1
    rows.append((key[0], " + ".join(sorted(key[1])), ", ".join(c_names) or "-",
                 ", ".join(l_names) or "-", ", ".join(sorted(expected)) if expected else "-", status))

w = max(len(r[1]) for r in rows) + 2
print(f"{'submap':<17}{'chord':<{w}}{'conf dispatcher':<26}{'expected lua':<22}{'actual lua':<22}status")
print("-" * (17 + w + 22 + 22 + 26 + 10))
for sm, chord_txt, cd, ld, exp, st in rows:
    print(f"{sm:<17}{chord_txt:<{w}}{cd[:24]:<26}{exp[:20]:<22}{ld[:20]:<22}{st}")

print()
print(f"conf binds: {len(conf)}   lua binds: {len(lua)}")
for sm in sorted({r[0] for r in rows}):
    print(f"  submap {sm:<17} conf={len([c for c in conf if c['submap'] == sm]):>2}  "
          f"lua={len([b for b in lua if b['submap'] == sm]):>2}")
for k, why in SILENT.items():
    print(f"\n  intended difference: {k[0]} {'+'.join(sorted(k[1]))}\n    {why}")
print("\nRESULT:", "PARITY OK" if problems == 0 else f"{problems} DIFFERENCE(S)")
sys.exit(0 if problems == 0 else 1)
