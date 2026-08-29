#!/bin/bash
stdbuf -oL monitor-sensor | while IFS= read -r line; do
    rotation="$(echo $line | sed -En "s/^.*orientation changed: (.*)/\1/p")"
    case "$rotation" in
        normal) swaymsg output eDP-1 transform 0 ;;
        bottom-up) swaymsg output eDP-1 transform 180 ;;
        right-up) swaymsg output eDP-1 transform 90 ;;
        left-up) swaymsg output eDP-1 transform 270 ;;
    esac
done
