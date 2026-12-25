#!/usr/bin/env bash
# Song line for hyprlock. Prints nothing unless something is playing.
[ "$(playerctl status 2>/dev/null)" = "Playing" ] || exit 0

artist=$(playerctl metadata artist 2>/dev/null)
title=$(playerctl metadata title 2>/dev/null)
song="${artist:+$artist - }$title"
[ -n "$song" ] || exit 0
[ "${#song}" -gt 40 ] && song="${song:0:40}..."

# hyprlock reads labels as Pango markup, so a plain "&" or "<" would break it
printf '%s\n' "󰎈 $song" | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g'
