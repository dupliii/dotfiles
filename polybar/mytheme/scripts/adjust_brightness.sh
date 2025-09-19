#!/bin/bash

# Script to adjust screen brightness using xrandr
# Usage: ./adjust_brightness_xrandr.sh [up|down|set VALUE]
# Requires: xrandr installed

# Check if xrandr is installed
if ! command -v xrandr >/dev/null 2>&1; then
    echo "Error: xrandr not installed. Install with 'sudo apt install x11-xserver-utils' or equivalent."
    exit 1
fi

# Get primary connected display
output=$(xrandr --current | grep -w connected | awk '{print $1}' | head -n 1)
if [ -z "$output" ]; then
    echo "Error: No connected display found"
    exit 1
fi

# Get current brightness
current=$(xrandr --verbose | grep -i brightness | head -n 1 | awk '{print $2}')
current_pct=$(echo "$current * 100" | bc -l | awk '{printf "%.0f", $1}')
echo "Debug: Current brightness: $current_pct%"

case "$1" in
    up)
        new=$(echo "$current + 0.1" | bc -l)
        [ $(echo "$new > 1.0" | bc -l) -eq 1 ] && new=1.0
        echo "Debug: Increasing brightness by 10%"
        xrandr --output "$output" --brightness "$new"
        new_pct=$(echo "$new * 100" | bc -l | awk '{printf "%.0f", $1}')
        echo "Brightness set to $new_pct%"
        ;;
    down)
        new=$(echo "$current - 0.1" | bc -l)
        [ $(echo "$new < 0.1" | bc -l) -eq 1 ] && new=0.1
        echo "Debug: Decreasing brightness by 10%"
        xrandr --output "$output" --brightness "$new"
        new_pct=$(echo "$new * 100" | bc -l | awk '{printf "%.0f", $1}')
        echo "Brightness set to $new_pct%"
        ;;
    set)
        if [ -z "$2" ]; then
            echo "Error: Please provide a brightness value (1-100)"
            exit 1
        fi
        if ! [[ "$2" =~ ^[0-9]+$ ]] || [ "$2" -lt 1 ] || [ "$2" -gt 100 ]; then
            echo "Error: Brightness value must be between 1 and 100"
            exit 1
        fi
        new=$(echo "$2 / 100" | bc -l)
        echo "Debug: Setting brightness to $2%"
        xrandr --output "$output" --brightness "$new"
        echo "Brightness set to $2%"
        ;;
    *)
        echo "Usage: $0 [up|down|set VALUE]"
        echo "  up: Increase brightness by 10%"
        echo "  down: Decrease brightness by 10%"
        echo "  set VALUE: Set brightness to VALUE (1-100)"
        exit 1
        ;;
esac
