#!/usr/bin/env bash

WALLPAPER_DIR="$HOME/wallpaper"

# Generate menu with image previews
menu() {
  find "$WALLPAPER_DIR" -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" \) |
    while read -r img; do
      echo "img:$img"
    done
}

# Select wallpaper
choice=$(menu | wofi --show dmenu --prompt "Pick wallpaper")

# Extract actual path
selected="${choice#img:}"
ln -sf "$selected" ~/.cache/current_wallpaper

# Exit if nothing selected
[ -z "$selected" ] && exit

# Get monitor automatically
monitor=$(hyprctl monitors | awk '/Monitor/ {print $2; exit}')

# Set wallpaper (hyprpaper)
hyprctl hyprpaper preload "$selected"
hyprctl hyprpaper wallpaper "$monitor,$selected"

# Generate colors
wal -i "$selected"

# Restart waybar
killall waybar 2>/dev/null
waybar &

eww reload &
