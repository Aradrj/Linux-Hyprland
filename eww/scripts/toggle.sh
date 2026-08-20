#!/bin/bash
if eww active-windows | grep -q "quicksliders"; then
  eww close quicksliders
else
  eww open quicksliders
fi
