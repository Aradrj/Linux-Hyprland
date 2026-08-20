#!/bin/bash

chosen=$(find ~/.config -maxdepth 3 -name "*.conf" -o -name "*.jsonc" -o -name "*.ini" -o -name "*.toml" -o -name "*.sh" -o -name "*.css" -o -name "*.yuck" -o -name "*.scss" 2>/dev/null |
  sed "s|$HOME/||" |
  wofi --dmenu --prompt "Edit Config")

[ -n "$chosen" ] && kitty -e nvim "$HOME/$chosen"
