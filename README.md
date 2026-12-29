# MangoWM dotfiles

Minimal Wayland desktop configuration: **MangoWM** with **Foot**, **Fuzzel**, and **swaybg**.

- **Modifier key:** Super (`MOD = Super`; no Alt bindings)
- **Keyboard layout:** Italian (`xkb_rules_layout=it`)
- **Accent color:** lime green (`#B6F36B`) on a dark background
- **Font:** JetBrainsMono Nerd Font Mono
- **Wallpaper:** `Pictures/wallhaven-8g9kxk.jpg` (3840×2160), shown in `fill` mode

## Contents

```text
.config/
├── mango/config.conf   # MangoWM: theme, keybindings, autostart, Italian layout
├── foot/foot.ini       # Foot: font and lime-on-dark color scheme
└── fuzzel/fuzzel.ini   # Fuzzel: font, layout, and lime-on-dark theme
Pictures/
└── wallhaven-8g9kxk.jpg
```

## Requirements

Install the desktop components and font:

```bash
sudo pacman -S --needed mangowm foot fuzzel swaybg ttf-jetbrains-mono-nerd
```

> **Note:** `config.conf` currently launches swaybg from `/home/ant/.local/bin/swaybg`, where it was installed from the official Arch package because `sudo` was unavailable at setup time. After installing the `swaybg` package system-wide, update the `exec_once` line in `.config/mango/config.conf` to use `swaybg` (or `/usr/bin/swaybg`).

## Restore

Copy the configuration and wallpaper into your home directory:

```bash
cp -r .config Pictures "$HOME"/
```

This overwrites files with the same names, so back up any existing configs first.

If you use a different home directory or place `swaybg` elsewhere, update the `exec_once` line at the top of `.config/mango/config.conf`.

Then start MangoWM by selecting the **Mango** session at the login screen or running `mango` from a TTY.

## Keybindings

`MOD` is the Super (Windows/Command) key.

| Keys | Action |
| --- | --- |
| `Super+Return` | Launch Foot |
| `Super+Space` | Launch Fuzzel |
| `Super+Q` | Close active window |
| `Super+Shift+Q` | Quit MangoWM |
| `Super+Arrows` | Focus window in direction |
| `Super+Shift+Arrows` | Move window in direction |
| `Super+1` … `Super+9` | Switch to tag 1–9 |
| `Super+Shift+1` … `Super+Shift+9` | Move window to tag 1–9 |
| `Super+F` | Toggle fullscreen |
| `Super+Shift+Space` | Toggle floating |
| `Super+Tab` | Toggle workspace overview |
| `Super+N` | Cycle layout |
| `Super+R` | Reload config |
| `Super+Left drag` | Move window |
| `Super+Right drag` | Resize window |

## Validate

```bash
mango -c ~/.config/mango/config.conf -p
foot --check-config
fuzzel --check-config
```
