# MangoWM dotfiles

Minimal Wayland desktop configuration: **MangoWM** with **Foot**, **Fuzzel**, **Waybar**, and **swaybg**.

- **Modifier key:** Super (`MOD = Super`; no Alt bindings)
- **Keyboard layout:** Italian (`xkb_rules_layout=it`)
- **Accent color:** lime green (`#B6F36B`) on a dark background
- **Font:** JetBrainsMono Nerd Font Mono
- **Wallpaper:** `Pictures/wallhaven-8g9kxk.jpg` (3840×2160), shown in `fill` mode
- **Topbar:** translucent 32px Waybar strip with tags, focused window title, and clock
- **Dock:** translucent centered Waybar taskbar pill at the bottom

## Contents

```text
.config/
├── mango/config.conf   # MangoWM: theme, keybindings, autostart, Italian layout
├── foot/foot.ini       # Foot: font and lime-on-dark color scheme
├── fuzzel/fuzzel.ini   # Fuzzel: font, layout, and lime-on-dark theme
└── waybar/
    ├── topbar/
    │   ├── config.jsonc
    │   └── style.css
    └── dock/
        ├── config.jsonc
        └── style.css
Pictures/
└── wallhaven-8g9kxk.jpg
```

## Requirements

Install the desktop components and font:

```bash
sudo pacman -S --needed mangowm foot fuzzel swaybg waybar ttf-jetbrains-mono-nerd
```

## Restore

Copy the configuration and wallpaper into your home directory:

```bash
cp -r .config Pictures "$HOME"/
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
python -m json.tool ~/.config/waybar/topbar/config.jsonc >/dev/null
python -m json.tool ~/.config/waybar/dock/config.jsonc >/dev/null
```
