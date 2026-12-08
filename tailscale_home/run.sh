#!/bin/sh
# Tailscale as the home's subnet router. Userspace networking: no kernel TUN, no ip forwarding needed on HA OS.
# The login state is kept in /data (survives restarts and updates).
ROUTES=$(jq -r '.routes // "10.100.102.0/24"' /data/options.json)
HOST=$(jq -r '.hostname // "home-assistant"' /data/options.json)
mkdir -p /var/run/tailscale
tailscaled --tun=userspace-networking --state=/data/tailscaled.state --socket=/var/run/tailscale/tailscaled.sock --port=41641 &
TSD=$!
sleep 3
# prints "To authenticate, visit: https://login.tailscale.com/a/..." in the log the first time
tailscale --socket=/var/run/tailscale/tailscaled.sock up --hostname="$HOST" --advertise-routes="$ROUTES" --accept-dns=false --reset
tailscale --socket=/var/run/tailscale/tailscaled.sock status || true
wait $TSD
