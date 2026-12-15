# UII VPN

strongSwan (`swanctl`), connection `uii`, IKEv1. Use `vpn-uii-up` /
`vpn-uii-down`; Waybar shows an indicator while the tunnel is up.

- **Package:** Arch's strongswan lacks IKEv1, so a local rebuild is installed
  and held by `IgnorePkg`. Sources: `~/uii-vpn/strongswan-ikev1/`.
- **Rebuild** only for a new strongswan release or a linked-library soname bump:
  update the PKGBUILD (keep `--enable-ikev1`), `makepkg -f`, `sudo pacman -U`.
- **Kernel upgrade:** just reboot before connecting.
- **Passwords:** don't loop retries; the account may lock.
- **Secrets** live in `/etc/swanctl/conf.d/uii.conf`. Never copy them here.
