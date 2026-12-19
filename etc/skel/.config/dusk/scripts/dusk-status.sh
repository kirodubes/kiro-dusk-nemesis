#!/bin/sh
# dusk-status.sh — feed dusk's built-in status bar via the root window name.
# dusk (like dwm) reads WM_NAME on the root window and renders it as the bar
# status. Extend the printf below with battery, volume, updates, etc.

# xsetroot fails once X is gone, so the loop ends with the session instead of outliving the logout.
# Every 2 s, not 30: dusk draws its bar only on a status update, so after Super+Shift+R (dusk restarts in place,
# this loop keeps running) and at login the bar stayed blank until the next one, up to 30 s.
while true; do
    xsetroot -name "  $(date '+%a %d %b  %H:%M')  " || exit 0
    sleep 2
done
