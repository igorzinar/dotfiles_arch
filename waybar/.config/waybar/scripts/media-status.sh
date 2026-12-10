#!/usr/bin/env bash
# Play/pause button for the media drawer. Follows the player status and prints
# one JSON line per change: the icon is the action a click will do.
# No player (or stopped) prints an empty text, which hides the button.
playerctl --follow status 2>/dev/null | while read -r status; do
  case "$status" in
    Playing) printf '{"text":"󰏤","class":"playing","tooltip":"Pause"}\n' ;;
    Paused)  printf '{"text":"󰐊","class":"paused","tooltip":"Play"}\n' ;;
    *)       printf '{"text":"","class":"stopped"}\n' ;;
  esac
done
