#!/usr/bin/env bash
# vpn-status.sh — waybar custom module shown only while the UII strongSwan VPN is up.
# Prints empty text (module hidden) otherwise.
#
# `swanctl --list-sas` needs root, so this reads routing state instead: with a
# full-tunnel virtual IP, charon installs a default route in table 220 sourced
# from that IP. A leftover virtual IP, DNS entry or active service is not enough.
set -euo pipefail

# table 220 doesn't exist while disconnected, so `ip` fails there
route="$(ip -4 route show table 220 default 2>/dev/null || true)"

if [[ $route =~ (^|[[:space:]])src[[:space:]]+([0-9.]+) ]]; then
	printf '{"text":"󰖂 UII","tooltip":"UII VPN connected\\nVirtual IP: %s","class":"connected"}\n' "${BASH_REMATCH[2]}"
else
	echo '{"text":""}'
fi
