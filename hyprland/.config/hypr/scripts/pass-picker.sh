#!/usr/bin/env bash
# Pick a pass entry with wofi and copy its password (pass clears it after 45 s).
# Bound to SUPER+SHIFT+P in hyprland.lua.
store="${PASSWORD_STORE_DIR:-$HOME/.password-store}"

entry=$(cd "$store" && find . -name '*.gpg' | sed 's|^\./||; s|\.gpg$||' | sort \
        | wofi --dmenu --prompt "pass" --insensitive) || exit 0
[ -n "$entry" ] || exit 0

if pass -c "$entry" >/dev/null 2>&1; then
  notify-send -t 3000 "pass" "Copied $entry (clears in 45 s)"
else
  notify-send -u critical "pass" "Could not decrypt $entry (YubiKey plugged in? touched?)"
fi
