#!/usr/bin/env bash
# Made by Lucifer
# Telegram: @LuciferXFighter
# battery-drain
# Problem: your laptop battery dies too fast and you do not know what
# is draining it. This script shows battery health/state and lists the
# 10 processes using the most CPU right now — usually the culprit.
#
# Usage:
#   ./battery-drain.sh
#
# Notes: battery details use upower when available, otherwise sysfs.

set -euo pipefail

echo "== Battery =="
if command -v upower >/dev/null 2>&1; then
    BATTERY=$(upower -e 2>/dev/null | grep -i battery | head -n 1)
    if [ -n "$BATTERY" ]; then
        upower -i "$BATTERY" 2>/dev/null | grep -E 'state|percentage|time to|energy-rate' || echo "No battery details available."
    else
        echo "No battery found."
    fi
elif [ -f /sys/class/power_supply/BAT0/capacity ]; then
    echo "Capacity: $(cat /sys/class/power_supply/BAT0/capacity)%"
    echo "Status: $(cat /sys/class/power_supply/BAT0/status)"
else
    echo "No battery info found on this machine."
fi

echo
echo "== Top 10 CPU-hungry processes =="
ps aux --sort=-%cpu | head -11

echo
echo "Tip: a process stuck near 100% CPU is usually what drains the battery."
