#!/bin/bash
VOL=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d", $2 * 100}')
BRIGHT=$(brightnessctl -m | awk -F, '{gsub(/%/, "", $4); print $4}')
eww update vol="$VOL"
eww update bright="$BRIGHT"
