# Home server (iris)

Ubuntu 24.04 laptop running sway, used as a home server. SSH from anywhere goes
through a Cloudflare Tunnel, or through Tailscale for devices that cannot run
`cloudflared` (iPad).

Never store tunnel tokens, keys or passwords in this repo.

## Current setup

| Area | Setting | Where |
|---|---|---|
| SSH | keys only, no root login | `/etc/ssh/sshd_config.d/00-hardening.conf` |
| Lid | stays awake on AC or docked, suspends on battery | `/etc/systemd/logind.conf.d/server.conf` |
| Login screen | no idle suspend on AC | `gsettings` for the `gdm` user |
| Lid panel | off while closed | `.config/sway/config` |
| Containers | published ports bind to `127.0.0.1` | `/etc/docker/daemon.json` |
| Tunnel | `cloudflared` system service, `iris.infinitidea.com` to `ssh://localhost:22` | Cloudflare dashboard, Networking → Tunnels |
| Access | login required for the hostname | Cloudflare dashboard, Zero Trust → Access controls |
| Tailscale | `tailscaled` system service, plain SSH on port 22 | Tailscale admin console |

The files under `/etc` are not managed by this repo.

## Connect from a client

Install `cloudflared`, add the client's public key to `~/.ssh/authorized_keys` on
the server, then add to the client's `~/.ssh/config`:

```
Host iris
    HostName iris.infinitidea.com
    User harry
    ProxyCommand cloudflared access ssh --hostname %h
```

## Connect from iPad (Termius)

1. Install Tailscale and sign in with the same account as the server.
2. In Termius, use the server's Tailscale address (`tailscale ip -4` on the
   server), port `22`, user `harry`.
3. Assign the key to the host. Without it the login can fail with
   `Too many authentication failures`.

## Useful commands

```sh
systemctl status cloudflared tailscaled ssh
tailscale status
journalctl -u cloudflared -n 50
docker ps --format '{{.Names}} {{.Ports}}'
# screen stays black after opening the lid (run over SSH)
SWAYSOCK=$(ls /run/user/$(id -u)/sway-ipc.*.sock) swaymsg output eDP-1 enable
```

## Trimming (2026-12-25)

The laptop is still used as a backup desktop, so Sway, GDM and GNOME stay.

Disabled services:

```sh
# undo with `enable --now` instead of `disable --now`
sudo systemctl disable --now cups.service cups.socket cups.path \
  cups-browsed.service ModemManager.service gnome-remote-desktop.service \
  kerneloops.service
```

Removed apps (reinstall with `apt`; some need their vendor repository or `.deb`):
Insomnia, DBeaver, Valentina Studio (`vstudio`), Brave, qutebrowser, i3
(`i3 i3-wm i3status i3lock`), polybar, wofi, WezTerm, Obsidian, Zoom, Discord,
Vesktop, Firefox (apt and snap), GIMP, VLC.

- Zen is the default browser.
- Firefox data is in `snap saved` set 2 until it expires (about 31 days). To
  restore it, reinstall the snap, then run `sudo snap restore 2`.
- There is no video player or graphical database client.

Also cleared the `phpactor`, `npm` and browser caches; they rebuild on use.

### Second pass (2026-12-26)

```sh
# undo with `enable --now` instead of `disable --now`
sudo systemctl disable --now apport.service apport-autoreport.path \
  apport-autoreport.timer apport-forward.socket whoopsie.path openvpn.service \
  php8.2-fpm.service php8.3-fpm.service
```

- Ran `apt autoremove`, purged the leftover configs of removed apps, and removed
  old snap revisions.
- Journal capped at 200 MB in `/etc/systemd/journald.conf.d/size.conf`; delete
  the file and restart `systemd-journald` to undo.
- PHP 8.2 and 8.3 CLI stay installed; the nginx sites use 8.4.
- Keep `dnsmasq`: `systemd-resolved` sends `.test` lookups to it.
- `meilisearch`, `postgres-16` and `redis` now restart automatically
  (`docker update --restart no <name>` to undo).
- Removed Dropbox. It was not linked to an account. `~/Dropbox` is kept as a
  plain local folder, which `.config/note.yaml` still uses for notes.
- Removed the Brave, WezTerm, Mozilla and Dropbox apt sources, with unused keys
  and pins. Add the Mozilla source back before installing Firefox with `apt`, or
  Ubuntu installs the snap.
- pacstall rebuilds (for example `fastfetch-git`) reinstall build dependencies.
  Clear them with `sudo apt autoremove`.

## Open items

### Verify

- [ ] `ssh iris` from outside the home network (phone hotspot)
- [ ] Reboot without logging in, then connect: Wi-Fi, SSH and tunnel come back
- [ ] Close the lid on AC, connect, reopen: screen and waybar return
- [ ] Tailscale key expiry is disabled for `iris` (admin console)
- [ ] Connect from the iPad on mobile data
- [ ] Access policy allows only my own email
- [ ] Rotate the tunnel token if the installed one was ever shared

### To do

- [ ] **Backups:** dump the databases in Docker volumes, copy them and important
      files off this machine (destination undecided), and test a restore
- [ ] Two-factor authentication on the Cloudflare account
- [ ] Firewall: `sudo ufw allow OpenSSH && sudo ufw enable` (blocks other devices
      from everything except SSH)
- [ ] nginx `.test` sites are reachable on the local network; limit to localhost
      (the firewall item also covers this)
- [ ] Cap battery charge at 80%, persisted across reboots
- [ ] Add keys for other devices (phone etc.); iPad is done

### Nice to have

- [ ] Uptime monitor with alerts
- [ ] Ethernet instead of Wi-Fi
