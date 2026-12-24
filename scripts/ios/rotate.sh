#!/usr/bin/env bash
# Turns the simulator a quarter, through the Simulator app's own menu (Device > Rotate Left): AXe's rotate works only on
# the iPhone Duo and real devices. Usage: bash scripts/ios/rotate.sh left|right
set -euo pipefail
# How far it is turned now, in degrees against the clock: scripts/ios/screen.py turns the picture back with it.
STATE="${RUNNER_TEMP:-/tmp}/turned"
[ "${1:-left}" = right ] && STEP=270 || STEP=90
NOW=$(( ( $(cat "$STATE" 2>/dev/null || echo 0) + STEP ) % 360 ))
case "${1:-left}" in right) ITEM="Rotate Right" ;; *) ITEM="Rotate Left" ;; esac
pgrep -x Simulator >/dev/null || { open -a "$(xcode-select -p)/Applications/Simulator.app"; sleep 10; }
osascript -e 'tell application "Simulator" to activate' -e 'delay 1' \
  -e "tell application \"System Events\" to tell process \"Simulator\" to click menu item \"$ITEM\" of menu \"Device\" of menu bar 1"
echo "$NOW" > "$STATE"
