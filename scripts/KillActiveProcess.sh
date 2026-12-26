#!/usr/bin/env bash
# ==================================================
#  KoolDots (2026)
#  Project URL: https://github.com/LinuxBeginnings
#  License: GNU GPLv3
#  SPDX-License-Identifier: GPL-3.0-or-later
# ==================================================

# Copied from Discord post. Thanks to @Zorg

window=$(hyprctl activewindow -j)

pid=$(jq -r '.pid // empty' <<<"$window")

if [[ ! "$pid" =~ ^[0-9]+$ ]]; then
  notify-send -u low "Close Window" "No active window found."
  exit 1
fi

# Send SIGTERM - correct close. App will save all needed data before close
kill -TERM "$pid" 2>/dev/null || exit 0
