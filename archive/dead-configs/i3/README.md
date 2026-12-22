# i3 configuration

Portable X11 i3 setup from this dotfiles repo. It is used as the X11 alternative
to the Hyprland/Sway configs and is designed to work on both the Arch side of
this repo and a stock Ubuntu machine.

Requires **i3 4.14+** (Ubuntu 20.04+ and later are fine). Anything that is not
installed is guarded at runtime, so a missing optional package will not break
the session.

## Requirements

### Ubuntu / Debian

```bash
sudo apt install i3 i3lock rofi dunst picom polybar flameshot xss-lock \
  x11-xserver-utils xinput xdg-utils dex feh udiskie pulseaudio-utils \
  imagemagick
```

A terminal and a browser are detected automatically (see [Detection order](#detection-order)).
For the icon font, install JetBrains Mono / a Nerd Font if available; a
`DejaVu Sans Mono` fallback is already configured.

### Arch

```bash
sudo pacman -S i3-wm i3lock rofi dunst picom polybar flameshot xss-lock \
  xorg-xrandr xorg-xinput dex feh udiskie imagemagick libpulse
```

## Install and start

With GNU Stow from the repo root:

```bash
stow .          # creates/symlinks ~/.config/i3
```

Or copy this directory to `~/.config/i3` manually.

Start i3 either from a display-manager session or from `~/.xinitrc`:

```bash
exec i3
```

Validate the config before restarting:

```bash
i3 -C -c ~/.config/i3/config
```

Then reload with `Super+Shift+c` or fully restart with `Super+Shift+r`.

## Files

| File | Purpose |
| --- | --- |
| `config` | Main i3 config: mod key (`Super`), fonts, keybindings, gaps, colors. |
| `autostart.sh` | Guarded one-time startup: XDG autostart, screen locker, display/input setup, compositor, wallpaper, daemons. |
| `launch.sh` | Picks an available terminal, browser, file manager, or browser app window. |
| `setup-workspaces.sh` | Places workspaces on connected outputs using `xrandr` + `i3-msg` (no hardcoded monitor names). |
| `screen-settings.sh` | Configures monitors generically; external display goes left of the internal panel. |
| `xinput-settings.sh` | Applies tap/natural-scroll/accel settings to any detected touchpad. |
| `battery-warning.sh` | Low/critical battery notifications; `--loop` runs a single 60s monitor loop. |
| `focus-pointer.sh` | Optional: warp the pointer to the focused window. Not started by default; needs `jq` and `xdotool`. |

## Keybindings

`$mod` is `Mod4` (Super/Windows).

### Launching

| Keys | Action |
| --- | --- |
| `Super+Return` | Terminal |
| `Super+m` | Browser |
| `Super+Shift+f` | File manager |
| `Super+d` | rofi app/menu launcher |
| `Super+a` | ChatGPT web app |
| `Super+Shift+a` | TickTick web app |
| `Super+s` | WhatsApp web app |
| `Super+Shift+s` | Telegram web app |
| `Super+Shift+p` | Flameshot screenshot |
| `Super+Shift+w` | Random wallpaper from the active theme |

### Navigation and windows

| Keys | Action |
| --- | --- |
| `Super+h/j/k/l` or arrows | Focus left/down/up/right |
| `Super+Shift+h/j/k/l` or `Shift+arrows` | Move focused window left/down/up/right |
| `Super+f` | Toggle fullscreen |
| `Super+w` | Tabbed layout |
| `Super+e` | Toggle split layout |
| `Super+Shift+b` / `Super+Shift+v` | Split horizontal / vertical |
| `Super+space` | Toggle focus between tiled/floating |
| `Super+Shift+space` | Toggle current window floating |
| `Super+q` or `Super+Shift+q` | Close/kill window |
| `Super+r` | Enter resize mode (`h/j/k/l`, arrows, `Return`/`Escape` to exit) |

### Workspaces and displays

| Keys | Action |
| --- | --- |
| `Super+1` … `Super+0` | Switch to workspace 1–10 |
| `Super+Shift+1` … `Super+Shift+0` | Move focused window to workspace 1–10 |
| `Super+Ctrl+arrows` | Move current workspace to another output |
| `Super+g` | Increase inner gaps |
| `Super+Shift+g` | Clear gaps on the current workspace |

### Session

| Keys | Action |
| --- | --- |
| `Super+Escape` / `Super+Shift+x` | Lock screen |
| `Super+b` | Toggle polybar |
| `Super+Shift+t` | Toggle picom transparency |
| `Super+Shift+c` | Reload config |
| `Super+Shift+r` | Restart i3 |
| `Super+Shift+e` | Exit i3 with confirmation nagbar |

## Detection order

`launch.sh` tries programs in this order and uses the first one found in
`PATH`:

- **Terminal:** ghostty → gnome-terminal → xfce4-terminal → konsole → kitty → alacritty → xterm
- **Browser:** brave-browser-stable → brave-browser → google-chrome-stable → google-chrome → chromium → chromium-browser → firefox → `xdg-open`
- **File manager:** nautilus → thunar → nemo → pcmanfm → dolphin → `xdg-open ~`
- **Web app URLs:** Chromium/Brave-style `--app=` window; otherwise the default browser via `xdg-open`.

Edit the lists in `launch.sh` to change the preference order.

## Multi-monitor behavior

`setup-workspaces.sh` runs on every i3 start/restart:

- **One output:** no assignments; all workspaces stay on that display.
- **Multiple outputs:** the built-in panel (`eDP-*`, `LVDS-*`, `PANEL-*`) gets
  workspace 1, and the first other output gets workspaces 2–10. If no built-in
  panel is detected, the first detected output is used instead.

`screen-settings.sh` mirrors that logic for `xrandr`: with two displays, the
external one is placed to the left of the internal one. Both scripts use
`--auto` modes instead of hardcoded resolutions.

You can always move a workspace manually with `Super+Ctrl+arrow`.

## Lock screen and wallpaper

`~/.config/i3lock/lock.sh` is used by the lock keybindings. It:

1. Reads the active theme from `~/.cache/theme-current` (defaults to `mocha`).
2. Picks a random image from `~/wallpapers/<theme>`, falling back to `~/wallpapers`.
3. Scales it to the current resolution with ImageMagick if available.
4. Falls back to plain `i3lock` if no image or no tooling is present.

## Ubuntu notes

- i3 is **X11 only**. Start it as a dedicated X11/i3 session, not inside a
  Wayland session. If you use Ubuntu GNOME, avoid launching i3 on top of
  GNOME Shell or the `Super` key will be grabbed by GNOME.
- Audio keys use `pactl`. On Ubuntu with PipeWire, the `pulseaudio-utils`
  package provides the PulseAudio-compatible interface.
- `polybar/launch.sh` and `picom/launch.sh` live outside this directory and
  still contain some distro-specific logic. If the bar or compositor does not
  appear, check those two scripts next.
- If something does not autostart, check that its package is installed; all
  autostart entries in `autostart.sh` are skipped quietly when missing.

## Customization

- Change the launcher variables at the top of `config` or edit `launch.sh`.
- Comment out unwanted entries in `autostart.sh`.
- The color variables near the bottom of `config` are Catppuccin mocha values;
  replace them if you want a different palette.
