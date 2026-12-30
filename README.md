# MangoWM dotfiles

Minimal Wayland desktop configuration: **MangoWM** with **Foot**, **Fuzzel**, **Waybar**, **swaybg**, and the **ly** login screen.

- **Modifier key:** Super (`MOD = Super`; no Alt bindings)
- **Keyboard layout:** Italian (`xkb_rules_layout=it`)
- **Accent color:** lime green (`#B6F36B`) on a dark background
- **Font:** JetBrainsMono Nerd Font Mono
- **Wallpaper:** `Pictures/wallhaven-8g9kxk.jpg` (3840×2160), shown in `fill` mode
- **Topbar:** translucent 32px Waybar strip with tags, focused window title, and clock
- **Dock:** translucent centered Waybar taskbar pill at the bottom
- **Login screen:** ly (TUI) with the same lime-on-dark palette, a `mango` box title, and a `HH:MM` clock
- **Layout:** scroller only on tags 1–9 (PaperWM-style horizontal strip; 80% columns, full-width single window)

## Contents

```text
.config/
├── mango/config.conf   # MangoWM: scroller layout, theme, keybindings, autostart
├── foot/foot.ini       # Foot: font and lime-on-dark color scheme
├── fuzzel/fuzzel.ini   # Fuzzel: font, layout, and lime-on-dark theme
└── waybar/
    ├── topbar/
    │   ├── config.jsonc
    │   └── style.css
    └── dock/
        ├── config.jsonc
        └── style.css
ly/
├── config.ini          # ly: lime-on-dark TUI theme (/etc/ly/config.ini)
└── startup.sh          # ly: sets the TTY 16-color palette to the theme (/etc/ly/startup.sh)
Pictures/
└── wallhaven-8g9kxk.jpg
```

## Requirements

Install the desktop components, login manager, and font:

```bash
sudo pacman -S --needed mangowm foot fuzzel swaybg waybar ly ttf-jetbrains-mono-nerd
```

## Restore

Copy the configuration and wallpaper into your home directory:

```bash
cp -r .config Pictures "$HOME"/
```

Then install the ly theme system-wide:

```bash
sudo install -m 644 ly/config.ini /etc/ly/config.ini
sudo install -m 755 ly/startup.sh /etc/ly/startup.sh
```

This overwrites files with the same names, so back up any existing configs first.

The autostart lines in `.config/mango/config.conf` and the MangoWM keybindings use absolute paths under `/home/ant`. If you use a different home directory, update those paths after copying.

Then start MangoWM by selecting the **Mango** session at the login screen or running `mango` from a TTY.

## Topbar and dock

Both bars are Waybar instances started by MangoWM. Their translucent dark backgrounds let the wallpaper show through (MangoWM blur is disabled), with lime accents matching Foot and Fuzzel.

- **Topbar tags 1–9:** left click switches to a tag; right click toggles the tag (`toggleview`). The active tag is lime, and the bar shows an `overview` button while the workspace overview is open.
- **Topbar center:** title of the focused window.
- **Topbar clock:** time (`HH:MM`); hover for the full date.
- **Dock:** left click activates an app, middle or right click closes it, and hovering shows the window title. The active app has a lime outline.

## Ly login screen

`ly/` holds the TUI login theme, installed under `/etc/ly/` (ly reads its config there, not from `~/.config`).

- **Palette:** background `#10140e` (Foot background / Mango `root_color`), text `#e8f0dc` (Foot foreground), lime border `#b6f36b` (Mango focus / Fuzzel border), pink errors `#ff7a90` (Mango urgent / Foot red).
- **Box:** lime frame centered on the screen, with `─ mango ─` embedded in the top border as the title. Session, login, and password rows are left-aligned like the other apps.
- **Chrome:** `F1`/`F2`/`F7`/brightness key hints top-left, `HH:MM` clock top-right (same as the Waybar topbar); the `Ly version ...` line is hidden, key hints and lock indicators stay on, and no background animation is used.
- **TTY palette:** the Linux console only has 16 colors (24-bit color codes are snapped to the nearest palette entry), so ly runs in eight-color mode (`full_color = false`) and `startup.sh` maps those 16 ANSI colors to the theme: black `#10140e`, red `#ff7a90`, green `#b6f36b`, white `#e8f0dc`, the rest from Foot. Errors use plain red rather than bold because the console renders bold as the bright palette entry.

ly 1.4.1 only themes `bg`, `fg`, `border_fg`, `error_bg`, and `error_fg`; all text (labels, inputs, hints, clock) uses `fg`, and a TTY box has square corners and the kernel console font, so there is no lime per-widget accent, border radius, or JetBrains Mono at the login prompt.

Changes take effect the next time ly starts (reboot or after restarting `ly@tty2` from a TTY). To preview without touching the active session, start a spare instance and switch to VT3:

```bash
sudo systemctl start ly@tty3   # view with Ctrl+Alt+F3, return with Ctrl+Alt+F2
sudo systemctl stop ly@tty3
```

## Scroller layout

All nine tags use MangoWM's `scroller` layout, and no other layout is bound. A single window fills the work area; additional windows open as 80%-width columns in a horizontal strip whose view follows focus.

- Column widths can be cycled through `0.5`, `0.8`, and `1.0`, or expanded to full width.
- Columns can hold stacked windows; use the scroller stack bindings below to add or remove a window from a stack.
- Existing focus and move bindings operate on the strip: left/right focus scrolls between columns, and move swaps the focused window with its neighbor.

## Keybindings

`MOD` is the Super (Windows/Command) key.

| Keys | Action |
| --- | --- |
| `Super+Return` | Launch Foot |
| `Super+Space` | Launch Fuzzel |
| `Super+Q` | Close active window |
| `Super+Shift+Q` | Quit MangoWM |
| `Super+Arrows` | Focus window in direction / scroll along the strip |
| `Super+Shift+Arrows` | Swap focused window with neighbor in direction |
| `Super+W` | Cycle column width preset (`0.5`, `0.8`, `1.0`) |
| `Super+E` | Expand focused column to full width |
| `Super+Ctrl+Arrows` | Move window into/out of a scroller stack |
| `Super+1` … `Super+9` | Switch to tag 1–9 |
| `Super+Shift+1` … `Super+Shift+9` | Move window to tag 1–9 |
| `Super+F` | Toggle fullscreen |
| `Super+Shift+Space` | Toggle floating |
| `Super+Tab` | Toggle workspace overview |
| `Super+R` | Reload config |
| `Super+Left drag` | Move window |
| `Super+Right drag` | Resize window |

## Validate

```bash
mango -c ~/.config/mango/config.conf -p
foot --check-config
fuzzel --check-config
python -m json.tool ~/.config/waybar/topbar/config.jsonc >/dev/null
python -m json.tool ~/.config/waybar/dock/config.jsonc >/dev/null
sh -n ly/startup.sh
```
