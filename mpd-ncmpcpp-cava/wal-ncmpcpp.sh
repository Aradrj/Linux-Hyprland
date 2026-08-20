#!/bin/bash
if [ ! -f "$HOME/.cache/wal/colors.sh" ]; then
  echo "pywal colors not found!"
  exit 1
fi

exec ncmpcpp "$@"
