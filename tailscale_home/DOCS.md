# Tailscale (home gateway)

Runs the official static Tailscale build as a subnet router, so devices on the tailnet reach the home network
(Home Assistant, eWeLink devices on the LAN, cameras) without depending on a tablet or PC at home.

1. Start the add-on and open its Log: follow the "To authenticate, visit" link once.
2. In the Tailscale admin console, approve the advertised route (default 10.100.102.0/24) and, ideally, disable key expiry for this machine.
