#!/usr/bin/env bash
# Hyprland config switch: same dotfiles, two configs.
#
#   hypr-start conf     -> --config ~/.config/hypr/hyprland.conf            (legacy, default)
#   hypr-start lua      -> --config ~/.config/hypr/hyprland.lua             (after you rename)
#   hypr-start lua-new  -> --config ~/.config/hypr/hyprland.lua.new         (test the working copy)
#
# Why --config at all: Hyprland 0.57 resolves the config in this order
# (src/config/supplementary/jeremy/Jeremy.cpp):
#   1. --config / HYPRLAND_CONFIG
#   2. $XDG_CONFIG_HOME/hypr/hyprland.lua  (then hyprlandd.lua)
#   3. $XDG_CONFIG_DIRS/hypr/hyprland.lua, /etc/xdg/hypr/hyprland.lua
#   4. none -> hyprland.conf is written as an example config
# There is no `include hyprland.conf` directive in Lua, so the only way to keep
# both usable is to pick one per start.
#
# Install: symlink into ~/.local/bin and use if needed:
#   ln -sf ~/dev/heiko/dotfiles/_hypr-migration/hypr-start.sh ~/.local/bin/hypr-start

set -euo pipefail

mode="${1:-}"
shift || true

case "$mode" in
    conf)    CFG="$HOME/.config/hypr/hyprland.conf" ;;
    lua)     CFG="$HOME/.config/hypr/hyprland.lua" ;;
    lua-new) CFG="$HOME/.config/hypr/hyprland.lua.new" ;;
    -h | --help | "")
        sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'
        exit 0
        ;;
    *)
        echo "hypr-start: unknown mode '$mode' (expected conf|lua|lua-new)" >&2
        exit 1
        ;;
esac

if [[ ! -r "$CFG" ]]; then
    echo "hypr-start: config not found: $CFG" >&2
    if [[ "$mode" == "lua" ]]; then
        echo "            still testing? use: hypr-start lua-new" >&2
    fi
    exit 1
fi

if ! command -v start-hyprland >/dev/null; then
    echo "hypr-start: start-hyprland not on PATH (Hyprland 0.56+ wrapper; older: hyprland)" >&2
    exit 1
fi

echo "hypr-start: start-hyprland -- --config $CFG" >&2
exec start-hyprland -- --config "$CFG" "$@"
