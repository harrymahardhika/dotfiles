# AGENTS.md

## Symlinks (GNU Stow)

`stow .` from `~/dotfiles` symlinks everything to `~`. `.stow-local-ignore` skips `.antidote` and `.git`. After editing a config, the change is live immediately — no re-stow needed.

Configs for software not currently installed (wezterm, sway, i3, polybar, wofi) live in `archive/dead-configs/` and are **not** stowed. Restore with `git mv archive/dead-configs/<name> .config/<name>` if you install the software again.

## ZSH Loading Order

1. `compinit` (completion system; replaces Oh-My-Zsh's `lib/completion.zsh`, must run before Antidote plugins that call `compdef`)
2. Antidote plugins from `.zsh_plugins.txt` (syntax-highlighting **excluded** here)
3. `eval "$(starship init zsh)"` — starship prompt (replaces custom `.zsh/prompt.zsh`)
4. `~/.zsh/*.zsh` modules (alphabetical: aliases, completion, config, exports, functions, history)
5. Syntax-highlighting sourced from `.cache/antidote/...` directly
6. FZF key bindings (last — keeps `Ctrl+R` bound)

New plugin: append to `.zsh_plugins.txt`, run `scripts/antidote-bootstrap.sh`. Reload: `reload`.

## Neovim

Two configs under `nvim-configs/`: `twelve`, `twenty-six`. Active one is a symlink at `~/.config/nvim`. Switch with `nvim-switch` (alias for `scripts/nvim-switch.sh`) — pass a name (`nvim-switch twenty-six`) or run bare for an interactive picker.

`nvim-configs/stylua.toml` is the shared Lua formatter config. `lazy-lock.json` files gitignored per config.

## Theme

Multi-theme, **mocha** is the default (see Theme Switching below). FZF colors in `.zsh/config.zsh` are palette-inlined, so they follow the active theme. Current theme is tracked in `~/.cache/theme-current` (not committed).

## Key Scripts

- `updateall` — full system update (pacman/apt + AUR + flatpak + snap + composer + npm/pnpm + uv). Run as non-root; sudo handled internally.
- `scripts/php-switch.sh` — switches user-level PHP shims (`~/.local/bin/php`, `pecl`, …) between installed versions (8.3/8.4). Ubuntu variant using `update-alternatives`: `scripts/php-switch-ubuntu.sh`
- `scripts/tmux/tmux-pick.sh` — fzf tmux session picker (bound to `prefix+s`)
- `scripts/nvim-switch.sh` — switches Neovim config symlink
- `scripts/hypr-binds.sh` — rofi keybind picker (parses `hyprland.lua`, executes the selected bind via `hyprctl dispatch`). Bound to `SUPER + /`. `--list` prints entries without launching rofi.
- `scripts/power-pick.sh` — rofi picker for `power-profiles-daemon` schemes (performance/balanced/power-saver). Bound to `SUPER + I`. Notifies on change and signals waybar (`RTMIN+8`) to refresh `custom/power_scheme` (`.config/waybar/scripts/power-scheme.sh`) immediately.
- `scripts/trash-cleanup.sh` — removes FreeDesktop trash items older than 7 days. Runs daily via `trash-cleanup.timer` (systemd --user). Accepts `--dry-run`. Alias: `trash-cleanup`.

## Theme Switching

`scripts/theme-switch.sh` (alias `theme-switch`, rofi frontend `theme-pick`) swaps the whole system between **mocha** (default), **kanagawa**, **tokyonight**, **rosepine**, and **gruvbox**.

- Themes driven by `themes/palettes/<name>.palette` (semantic color map). Payload files live in `themes/<name>/`; inline (non-payload) configs are rendered from mocha masters under `themes/mocha/inline/`.
- After editing a config that's inlined (see `sync-masters`), run `theme-switch sync-masters` so masters stay authoritative — switching is then lossless in both directions.
- Run `theme-switch apply <name> --dry` to preview. `apply` reloads services (mako/waybar/dunst), hyprctl, and terminals (kitty SIGUSR1, ghostty SIGUSR2; alacritty live-reloads).
- `.config/opencode/tui.json` holds the opencode TUI theme (built-ins `catppuccin`/`kanagawa`/`tokyonight`/`rosepine`/`gruvbox`).
- Wallpapers live in `wallpapers/<theme>/` (mocha, kanagawa, tokyonight, rosepine, gruvbox). `theme-switch apply` randomizes a wallpaper from the active theme's subdir via `set-wallpaper.sh` (awww), which reads `~/.cache/theme-current` and falls back to `wallpapers/` root.
- tmux: catppuccin/tmux only ships catppuccin flavors, so non-mocha themes inject a `# THEME-SWITCH @thm_* OVERRIDES` block at the end of `.tmux.conf` (after the tpm `run`). The plugin uses `set -ogq`, so leftovers are unset before re-sourcing.
- Payload names are short (`mocha`, `kanagawa`, `tokyonight`, `rosepine`, `gruvbox`) — not `catppuccin-mocha`.

## UII VPN

`vpn-uii-up` / `vpn-uii-down`. Never copy `/etc/swanctl/conf.d/uii.conf` or credentials into this repo. Notes: [scripts/uii-vpn/README.md](scripts/uii-vpn/README.md).

## Tmux

Prefix is `Ctrl+A` (not `Ctrl+B`). TPM plugins: clone `tmux-plugins/tpm` to `~/.tmux/plugins/tpm`, then `prefix+I` to install.

Popup/status scripts are called as `~/scripts/tmux/...` — that relies on a manual symlink outside stow: `ln -s dotfiles/scripts ~/scripts`.

## Gitignore

`nvim-configs/*/lazy-lock.json`, `*.log`, `.config/btop/*.conf` (btop overwrites it at runtime).
