#!/usr/bin/env bash

# Kill existing waybar instances
pkill waybar

# Small delay to avoid race conditions
sleep 0.5

# Restart waybar
waybar &
