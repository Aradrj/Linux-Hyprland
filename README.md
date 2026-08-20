# Hyprland Dotfiles

A personal Wayland desktop environment built on **Hyprland**, with a fully synced color theme (via `pywal`), custom scratchpads, a themed status bar, a terminal music player setup with audio visualization, and a keyboard-driven workflow.

## Screenshots

| | |
|---|---|
| ![](screenshots/2026-08-21_01-25.png) | ![](screenshots/2026-08-21_01-24.png) |
| ![](screenshots/2026-08-21_01-23.png) | ![](screenshots/2026-08-21_00-57.png) |

<!-- Drop 4 screenshots into a `screenshots/` folder in the repo root, named 1.png, 2.png, 3.png, 4.png (or update the paths above to match whatever names you use). -->

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Directory Structure](#directory-structure)
- [Dependencies](#dependencies)
- [Installation](#installation)
- [Component Breakdown](#component-breakdown)
- [Keybindings](#keybindings)

---

## Overview

This repository contains my personal Hyprland configuration, covering the window manager itself plus every supporting tool needed to run a complete desktop session: a status bar, an application launcher, quick-access scratchpads, a full music player setup with a live audio visualizer, a themed terminal and shell prompt, a power/logout menu, and a lock/idle system — all unified under a single color palette generated from the current wallpaper.

## Features

- **Automatic theme sync** — colors for Hyprland, Waybar, Wofi, eww, Kitty, and Ncmpcpp are all generated from the current wallpaper using `pywal`, so changing the wallpaper re-themes the entire desktop in one step.
- **Wallpaper picker** (`wallpaper.sh`) — a `wofi`-based menu with image previews; on selection it updates `hyprpaper`, regenerates the `pywal` palette, and reloads Waybar and eww.
- **Scratchpads via `pyprland`** — dropdown terminal windows for `htop` (system monitor) and `ncmpcpp` (music player), each with its own slide-in animation.
- **Quick sliders via `eww`** — a small volume/brightness overlay widget, independent from the scratchpads, with live volume/brightness polling.
- **Custom lock screen** (`hyprlock`) — synced background, clock, and greeting, all using the live wallpaper via a symlink so it always matches the current desktop background.
- **Idle management** (`hypridle`) — timed warning notification → auto-lock → display off, with an exception for Spotify playback.
- **Custom power menu** (`wlogout`) — lock, reboot, logout, and shutdown actions with themed icons and keybindings.
- **Music player + visualizer** — `mpd` as the backend daemon, `ncmpcpp` as the terminal client, and `cava` rendering a live spectrum visualizer (with a custom GLSL shader option) fed from an MPD FIFO output.
- **Config picker script** — a `wofi` menu that lists every config file under `~/.config` and opens the selected one in `nvim` inside a floating `kitty` terminal.
- **Themed terminal & prompt** — `kitty` and `starship` share a Tokyo Night-inspired palette.
- **System info on shell start** — `fastfetch` with a custom image logo instead of default distro ASCII art.

## Directory Structure

```
.
├── hypr/
│   ├── hyprland.conf
│   ├── hypridle.conf
│   ├── hyprlock.conf
│   ├── hyprpaper.conf
│   └── wallpaper.sh
├── waybar/
│   ├── config.jsonc
│   ├── style.css
│   └── scripts/
│       └── refresh.sh
├── wofi/
│   ├── config
│   └── style.css
├── eww/
│   ├── eww.yuck
│   ├── eww.scss
│   └── scripts/
│       ├── toggle.sh
│       └── update-sliders.sh
├── wlogout/
│   ├── layout
│   └── style.css
├── pyprland/
│   └── pyprland.toml
├── scripts/
│   └── config_picker.sh
├── kitty/
│   └── kitty.conf
├── starship/
│   └── starship.toml
├── mpd-ncmpcpp-cava/
│   ├── mpd.conf
│   ├── wal-ncmpcpp.sh
│   ├── ncmpcpp/
│   │   ├── config
│   │   └── bindings
│   └── cava/
│       ├── config
│       ├── pass_through.vert
│       ├── bar_spectrum.frag
│       └── northern_lights.frag
└── fastfetch/
    └── config.jsonc
```

## Dependencies

| Tool | Purpose |
|---|---|
| [Hyprland](https://hyprland.org) | Wayland compositor / window manager |
| [Waybar](https://github.com/Alexays/Waybar) | Status bar |
| [Wofi](https://hg.sr.ht/~scoopta/wofi) | Application launcher / dmenu replacement |
| [eww](https://github.com/elkowar/eww) | Widget system (volume/brightness sliders) |
| [pyprland](https://github.com/hyprland-community/pyprland) (`pypr`) | Scratchpad manager for Hyprland |
| [hypridle](https://github.com/hyprwm/hypridle) | Idle/lock management |
| [hyprlock](https://github.com/hyprwm/hyprlock) | Lock screen |
| [hyprpaper](https://github.com/hyprwm/hyprpaper) | Wallpaper daemon |
| [wlogout](https://github.com/ArtsyMacaw/wlogout) | Logout/power menu |
| [pywal](https://github.com/dylanaraps/pywal) (`wal`) | Generates a color palette from the wallpaper and applies it across all themed apps |
| [kitty](https://sw.kovidgoyal.net/kitty/) | Terminal emulator |
| [starship](https://starship.rs) | Cross-shell prompt |
| [MPD](https://www.musicpd.org/) | Music Player Daemon |
| [ncmpcpp](https://ncmpcpp.rybczak.net/) | Terminal MPD client |
| [cava](https://github.com/karlstav/cava) | Audio visualizer, fed from an MPD FIFO output |
| [fastfetch](https://github.com/fastfetch-cli/fastfetch) | System info fetcher, shown with a custom image logo |
| [playerctl](https://github.com/altdesktop/playerctl) | Media key control |
| `wpctl` (WirePlumber) | Volume control |
| `brightnessctl` | Screen brightness control |
| `blueman` | Bluetooth manager (right-click on the Waybar bluetooth module) |
| [swaync](https://github.com/ErikReider/SwayNotificationCenter) | Notification daemon (used by the Waybar notification module) |
| A Nerd Font (e.g. `MesloLGS Nerd Font`, `CodeNewRoman Nerd Font`) | Icon glyphs used throughout Waybar, Wofi, wlogout, and the lock screen |

## Installation

1. Install all dependencies listed above for your distribution.
2. Clone this repository:
   ```bash
   git clone https://github.com/Aradrj/<repo-name>.git
   cd <repo-name>
   ```
3. Symlink each folder into `~/.config/`:
   ```bash
   ln -sf "$(pwd)/hypr" ~/.config/hypr
   ln -sf "$(pwd)/waybar" ~/.config/waybar
   ln -sf "$(pwd)/wofi" ~/.config/wofi
   ln -sf "$(pwd)/eww" ~/.config/eww
   ln -sf "$(pwd)/wlogout" ~/.config/wlogout
   ln -sf "$(pwd)/pyprland/pyprland.toml" ~/.config/hypr/pyprland.toml
   ln -sf "$(pwd)/kitty" ~/.config/kitty
   ln -sf "$(pwd)/starship/starship.toml" ~/.config/starship.toml
   ln -sf "$(pwd)/mpd-ncmpcpp-cava/mpd.conf" ~/.config/mpd/mpd.conf
   ln -sf "$(pwd)/mpd-ncmpcpp-cava/ncmpcpp" ~/.config/ncmpcpp
   ln -sf "$(pwd)/mpd-ncmpcpp-cava/cava" ~/.config/cava
   ln -sf "$(pwd)/fastfetch" ~/.config/fastfetch
   ```
4. Make scripts executable:
   ```bash
   chmod +x hypr/wallpaper.sh \
            waybar/scripts/refresh.sh \
            eww/scripts/*.sh \
            scripts/config_picker.sh \
            mpd-ncmpcpp-cava/wal-ncmpcpp.sh
   ```
5. Generate an initial `pywal` palette so themed apps have colors to read on first launch:
   ```bash
   wal -i /path/to/your/wallpaper.png
   ln -sf /path/to/your/wallpaper.png ~/.cache/current_wallpaper
   ```
6. Start `mpd` and point its `music_directory` (in `mpd.conf`) at your own music folder.
7. Log into a Hyprland session. `waybar`, `hyprpaper`, `hypridle`, `pypr`, and `eww daemon` start automatically via `exec-once` in `hyprland.conf`.

## Component Breakdown

### Hyprland (`hypr/`)
The core compositor config: monitor setup, keybindings, window rules, animations, and `exec-once` autostart entries for the rest of the stack. Sources its color variables from the pywal-generated `colors-hyprland.conf`. `wallpaper.sh` provides a `wofi`-based wallpaper picker with live previews that updates `hyprpaper`, regenerates the pywal palette, and refreshes Waybar/eww.

### Waybar (`waybar/`)
Status bar with modules for volume, brightness, a color picker, workspaces, clock, notifications, network, bluetooth, battery, and CPU/memory/temperature grouped in a collapsible drawer. Styled to match the system's pywal palette.

### Wofi (`wofi/`)
Application launcher (`drun` mode), styled to match the system palette with a wallpaper backdrop and a distinct highlight color for the selected entry.

### eww (`eww/`)
A minimal floating widget with two sliders — volume (with mute toggle) and brightness — as a quick-access alternative to the Waybar modules. Values are polled live via `update-sliders.sh` and toggled independently via `toggle.sh`. The `eww daemon` starts at login so the widget opens instantly on first use.

### wlogout (`wlogout/`)
A themed power menu with four actions — lock, reboot, logout, shutdown — each with a custom icon, positioned via the `layout` file and styled in `style.css` to match the system palette.

### pyprland (`pyprland/`)
Defines two scratchpads launched with `pypr toggle <name>`:
- `taskbar` — a dropdown `kitty` terminal running `htop`, sliding in from the left.
- `music` — a dropdown `kitty` terminal running `ncmpcpp`, sliding in from the bottom.

### Scripts (`scripts/`)
`config_picker.sh` — searches `~/.config` for common config file types, presents them in a `wofi` menu, and opens the chosen file in `nvim` inside a floating terminal.

### Kitty (`kitty/`)
Terminal emulator config with pywal color sourcing, background transparency, and blur.

### Starship (`starship/`)
Shell prompt using a Tokyo Night-inspired palette, showing username, hostname, directory, git status, language runtime versions, command duration, and time.

### MPD / ncmpcpp / cava (`mpd-ncmpcpp-cava/`)
- `mpd.conf` configures the music daemon with a PipeWire audio output plus a FIFO output used to feed the visualizer.
- `wal-ncmpcpp.sh` is a wrapper that checks a pywal palette exists before launching `ncmpcpp`, so the terminal client picks up the current theme.
- `ncmpcpp/config` and `ncmpcpp/bindings` set up the player's layout, display format, and custom keybindings (including a visualizer toggle).
- `cava/config` drives a spectrum visualizer reading from the MPD FIFO, with support for a GLSL shader-based renderer (`pass_through.vert` + `bar_spectrum.frag`, with `northern_lights.frag` as an alternate shader).

### Fastfetch (`fastfetch/`)
System info display shown on new terminal sessions. Uses a custom image logo instead of the default distro ASCII art, alongside modules for OS, window manager, font, terminal, CPU, memory, disk, local IP, and the active color palette.

## Keybindings

| Keybind | Action |
|---|---|
| `SUPER + Return` | Open terminal (kitty) |
| `SUPER + W` | Close active window |
| `SUPER + M` | Exit Hyprland |
| `SUPER + E` | Open file manager (dolphin) |
| `SUPER + V` | Toggle floating |
| `SUPER + SPACE` | Open app launcher (wofi) |
| `SUPER + B` | Open browser |
| `SUPER + F` | Fullscreen |
| `SUPER + L` | Lock screen |
| `SUPER + G` | Toggle music scratchpad (ncmpcpp) |
| `SUPER + T` | Toggle taskbar scratchpad (htop) |
| `SUPER + R` | Toggle eww quick sliders |
| `SUPER + C` | Open config picker |
| `SUPER + S` | Toggle scratchpad workspace |
| `SUPER + SHIFT + →/←/↑/↓` | Resize active window |
| `SUPER + 1-0` | Switch workspace |
| `SUPER + SHIFT + 1-0` | Move window to workspace |
| `ALT + TAB` | Power/logout menu (wlogout) |
| `ALT + C` | Open wallpaper picker |
| `ALT + A` | Refresh Waybar |
| Media keys | Handled via `playerctl` (next/prev/play-pause) |

---

*This is a personal desktop configuration shared for reference and portfolio purposes. Feel free to fork and adapt it, but expect to tune paths, monitor names, and keybindings to your own setup.*
