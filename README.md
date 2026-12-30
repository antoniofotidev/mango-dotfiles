# MangoWM dotfiles

Minimal Wayland desktop configuration: **MangoWM** with **Foot**, **Fuzzel**, **Waybar**, **swaybg**, and the **ly** login screen.

- **Modifier key:** Super (`MOD = Super`; no Alt bindings)
- **Keyboard layout:** US (`xkb_rules_layout=us`)
- **Display:** `eDP-1` at 2× scale (2880×1800 native, 1440×900 logical)
- **Accent color:** lime green (`#B6F36B`) on a dark background for Foot and ly; the Waybar topbar, dock, and Fuzzel use neutral macOS-style frosted glass
- **Font:** JetBrainsMono Nerd Font Mono
- **Icons and cursor:** macOS Big Sur-style WhiteSur icons (`WhiteSur-dark`) and pointer (`WhiteSur-cursors`) in the dock, Fuzzel, and GTK apps
- **Wallpaper:** `Pictures/wallhaven-8g9kxk.jpg` (3840×2160), shown in `fill` mode
- **Topbar:** floating frosted 32px Waybar bar with 16px rounded corners, workspace tags with a white active pill, focused window title, and clock
- **Dock:** frosted macOS-style centered Waybar taskbar pill at the bottom
- **Fuzzel:** frosted-glass Spotlight-style launcher with a translucent white selection highlight
- **Login screen:** ly (TUI) with the same lime-on-dark palette, a `mango` box title, a `HH:MM` clock, and a muted ColorMix background
- **Layout:** scroller only on tags 1–9 (PaperWM-style horizontal strip; 80% columns, full-width single window)
- **Foot:** frosted-glass background (`alpha=0.88`) with MangoWM blur; text stays opaque
- **Motion:** quick, soft transitions in MangoWM; Fuzzel and Foot inherit them

## Contents

```text
.config/
├── mango/config.conf   # MangoWM: layout, theme, motion, layer rules, keybindings
├── foot/foot.ini       # Foot: font, frosted background, and lime-on-dark colors
├── fuzzel/fuzzel.ini   # Fuzzel: font, layout, WhiteSur icons, frosted theme, and namespace
└── waybar/
    ├── topbar/
    │   ├── config.jsonc
    │   └── style.css
    └── dock/
        ├── config.jsonc
        └── style.css
.profile                # Session cursor environment for Foot, Fuzzel, and GTK clients
ly/
├── config.ini          # ly: lime-on-dark TUI theme + muted ColorMix (/etc/ly/config.ini)
└── startup.sh          # ly: sets the TTY 16-color palette to the theme (/etc/ly/startup.sh)
Pictures/
└── wallhaven-8g9kxk.jpg
```

## Requirements

Install the desktop components, login manager, and font:

```bash
sudo pacman -S --needed mangowm foot fuzzel swaybg waybar ly ttf-jetbrains-mono-nerd
```

## Icons and cursor

Desktop icons and the pointer use the macOS Big Sur-style [WhiteSur icon theme](https://github.com/vinceliuice/WhiteSur-icon-theme) and [WhiteSur cursors](https://github.com/vinceliuice/WhiteSur-cursors), installed per user. They are not tracked in this repository:

- **Icons:** `WhiteSur-dark` is selected in the Waybar dock and Fuzzel, and for GTK apps. The installer also provides `WhiteSur` and `WhiteSur-light` under `~/.local/share/icons`.
- **Cursor:** MangoWM sets `cursor_theme=WhiteSur-cursors` and `cursor_size=24` directly in its config. `.profile` exports `XCURSOR_THEME` and `XCURSOR_SIZE` for client apps (ly sources it via `/etc/ly/setup.sh`), and GTK apps read the theme from gsettings.
- **Fuzzel:** application icons are enabled with `icon-theme=WhiteSur-dark`.

Install the themes and set the GTK preferences:

```bash
git clone --depth=1 https://github.com/vinceliuice/WhiteSur-icon-theme /tmp/WhiteSur-icon-theme
/tmp/WhiteSur-icon-theme/install.sh -b
git clone --depth=1 https://github.com/vinceliuice/WhiteSur-cursors /tmp/WhiteSur-cursors
/tmp/WhiteSur-cursors/install.sh

gsettings set org.gnome.desktop.interface icon-theme 'WhiteSur-dark'
gsettings set org.gnome.desktop.interface cursor-theme 'WhiteSur-cursors'
gsettings set org.gnome.desktop.interface cursor-size 24
```

`-b` installs the bolder panel icons recommended for the 2× display. MangoWM picks up the configured cursor theme on reload (`Super+R`); restart the dock or log in again for all apps to switch.

## Restore

Copy the configuration, wallpaper, and session environment into your home directory:

```bash
cp -r .config Pictures .profile "$HOME"/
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

Both bars are Waybar instances started by MangoWM with matching neutral frosted-glass backgrounds blurred by the compositor, subtle light borders, and inset highlights. The topbar floats 8px from the top and 12px from the sides with 16px rounded corners; the dock floats 12px from the bottom with 24px rounded corners. Both use white glass highlights instead of the lime accent.

- **Topbar tags 1–9:** left click switches to a tag; right click toggles the tag (`toggleview`). The active tag is a white pill with dark text, and the bar shows a matching white `overview` button while the workspace overview is open.
- **Topbar center:** title of the focused window.
- **Topbar clock:** time (`HH:MM`); hover for the full date.
- **Dock:** left click activates an app, middle or right click closes it, and hovering shows the window title. Icons come from `WhiteSur-dark` (falling back to `WhiteSur` and `hicolor`). Every running app has a small white indicator dot under its icon, with a larger, brighter dot for the active app; minimized apps stay dimmed.

## Motion

Animations are compositor-driven and restrained: quick ease-out entrances, faster exits, no bounce, and shadows stay off.

- **MangoWM:** windows open with a `200 ms` slide + fade and close with a `150 ms` slide + fade. Layout movement takes `220 ms`, tag switches `240 ms`, focus cross-fades in `140 ms` (unfocused windows sit at `0.94` opacity), and the workspace overview uses `200 ms` open, `150 ms` close, and `260 ms` scrolling. Entry/movement curves are `0.22,1,0.36,1`; exits use `0.4,0,1,1`.
- **Fuzzel:** Fuzzel has no native transitions of its own. It sets `namespace=fuzzel`, and MangoWM opens it with a subtle zoom (94% → 100%) + fade and closes it with a quick fade.
- **Foot:** Foot has no native transition settings and keeps its cursor steady. Its windows get MangoWM's open/close, scroller, tag, focus, and overview motion automatically. The terminal background is frosted: `alpha=0.88` (`alpha-mode=default`, so text stays opaque) with compositor-side blur (`blur=1`, radius `6`). Layer blur applies to both Waybar bars and Fuzzel. Foot's own `blur` option is not needed.
- **Waybar:** explicitly excluded from layer animations, so the bars stay still when MangoWM reloads or restarts them.
- **ly:** slow ColorMix (`60 ms` frames) using the black, bright-black, and black palette entries, so the background flows in dark olive/black while the solid login box and lime border stay crisp.

## Ly login screen

`ly/` holds the TUI login theme, installed under `/etc/ly/` (ly reads its config there, not from `~/.config`).

- **Palette:** background `#10140e` (Foot background / Mango `root_color`), text `#e8f0dc` (Foot foreground), lime border `#b6f36b` (Mango focus), pink errors `#ff7a90` (Mango urgent / Foot red).
- **Box:** lime frame centered on the screen, with `─ mango ─` embedded in the top border as the title. Session, login, and password rows are left-aligned like the other apps.
- **Chrome:** `F1`/`F2`/`F7`/brightness key hints top-left, `HH:MM` clock top-right (same as the Waybar topbar); the `Ly version ...` line is hidden, key hints and lock indicators stay on, and the background uses the muted ColorMix flow described under [Motion](#motion).
- **TTY palette:** the Linux console only has 16 colors (24-bit color codes are snapped to the nearest palette entry), so ly runs in eight-color mode (`full_color = false`) and `startup.sh` maps those 16 ANSI colors to the theme: black `#10140e`, red `#ff7a90`, green `#b6f36b`, white `#e8f0dc`, the rest from Foot. Errors use plain red rather than bold because the console renders bold as the bright palette entry. ColorMix uses termbox color IDs in this mode: `1` for black and `0x40000001` (`TB_BRIGHT | TB_BLACK`) for bright black `#6f7f62`.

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
