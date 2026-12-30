# Watching away from home (for server owners)

Viewers never configure networking: invitations carry everything their apps need, and apps pick a working, verified
route by themselves. The **owner** decides once how the server can be reached from outside. Settings → Remote access
walks through it and shows three separate results:

1. **Set up** — the settings for a public address and a secure connection are in place.
2. **Reached from outside** — confirmed by *you*: press "Check from outside" and open the link (or QR) on a phone using
   mobile data. No outside probe service is involved.
3. **Someone watched from outside** — a real playback or Live TV session was started from outside the home.


## The options

| Option | Who it suits | What you do | Video path |
| --- | --- | --- | --- |
| **Home network only** (default) | Everyone, immediately | Nothing | Direct |
| **Direct HTTPS with your own name** | Most homes with a public IPv4 address | A name pointing to your home (your domain, or a dynamic DNS name), one router port forward, a trusted certificate (automatic) | Direct, full quality |
| **Your existing reverse proxy** | People already running Caddy/nginx/Traefik | Point the proxy at Vydo, list it as trusted | Direct through your proxy |
| **Private network (Tailscale)** | Your own household devices | Install Tailscale on the server and on each device | Direct or via Tailscale's relays |
| Tunnel / relay | Connections that cannot accept incoming traffic (carrier-grade NAT) | **Not built into this version.** See "No port forwarding possible" | — |

**A free GitHub release does not include hosted relay bandwidth.** There is no Vydo company service in the path; if
your connection cannot accept incoming connections, you need one of the options under "No port forwarding possible".

## Direct HTTPS step by step

1. **A name.** Either a DNS A record at your domain (e.g. `media.example.com` → your home's public IPv4 address), or a
   dynamic DNS name. If your public address changes, paste your dynamic DNS provider's *update URL* in the wizard:
   it is stored encrypted and called every 15 minutes (most providers — e.g. DuckDNS, Dynu, No-IP — offer one).
2. **Router.** Forward TCP port **443** to this computer's HTTPS port (default 8443). Give the computer a fixed
   address on your network (DHCP reservation) so the forward keeps working. See "Automatic port opening" below:
   with UPnP on the router, Vydo forwards its HTTPS port itself (same public port, e.g. 8443, not 443).
3. **In Vydo:** choose "Direct, with your own name", enter `https://media.example.com`, keep the secure listener on
   (one server restart), turn on the trusted certificate. Let's Encrypt validates through port 443 (TLS-ALPN-01);
   port 80 is not needed. Try the staging option first if you are experimenting (production has weekly limits).
4. **Confirm:** "Check from outside" on a phone with Wi-Fi off. Then invite someone.

Renewal is automatic (checked twice a day, 30 days before expiry). If renewal fails, the current certificate keeps
working until it expires; the wizard shows the error and what to do (name not pointing home, port 443 not forwarded,
rate limit — wait and Vydo retries after 1, 2, 4, 8, then 12 hours).

Using your own certificate instead: set `tls_cert_path` and `tls_key_path` (PEM) in `vydo.toml` and restart.

## Automatic port opening (UPnP)

While remote access and HTTPS are on, Vydo asks the home router (UPnP Internet Gateway Device) to forward TCP
`https_port` (default 8443) to this PC, with the description "Vydo HTTPS" and a one-hour lease renewed every 20
minutes. It removes the forward when the server stops or when you switch "Open the port on my router automatically
(UPnP)" off in Settings → Remote access (`remote.upnp_enabled` in `vydo.toml`, on by default). Only the HTTPS port is
ever forwarded; the plain HTTP port never is.

- If another device already uses the public port, Vydo uses a free port between 8444 and 8460 instead; a forward that
  already leads to this PC is replaced.
- Routers that accept only permanent forwards get one without expiry, removed when Vydo stops.
- If the public address is empty or an `https://<ip>:<port>` address, Vydo keeps it in step with the router's internet
  address and port. A name you entered (e.g. `https://media.example.com`) is never changed.
- Remote access → diagnostics and the wizard say whether it worked ("Your router opened port 8443 automatically …").
  If the router has UPnP off or refuses, turn UPnP on in the router or forward the port yourself.
- It cannot help behind carrier-grade NAT or a second router: the status says so when the router's own internet
  address is not public.

## Tailscale (household devices)

Tailscale gives the server and your devices private `100.x.y.z` addresses over an encrypted WireGuard mesh. Nothing
is opened on the router. Vydo treats Tailscale addresses as **VPN** clients: they may use plain HTTP (the tunnel
encrypts), but only when remote access is on and the person has "Outside the home".

1. Install Tailscale on the server PC and sign in. Leave "Use exit node" off.
2. Install Tailscale on each device that should watch away from home, in the same tailnet.
3. In Vydo: Settings → Remote access → allow access from outside the home (keep "Private VPN" on; HTTPS can stay off
   for Tailscale), and give the people concerned "Outside the home".
4. Apps learn the server's Tailscale address automatically while they are at home. To add it by hand use
   `http://<tailscale ip>:8420` (`tailscale ip -4` on the server).
5. If Windows Firewall is on, allow TCP 8420 on the Tailscale interface only.

Tailscale and an IPTV source's own VPN tunnel do not interfere: Vydo's per-source VPN runs inside the server process
(no network adapter or routes), and Tailscale only adds routes for its own address range, as long as the server PC
neither uses nor offers a Tailscale exit node.

## Reverse proxy

Vydo listens on its HTTP port (8420); your proxy terminates HTTPS. In Vydo: Remote access → "Through your reverse
proxy", enter the public address and the proxy's IP address under **Trusted reverse proxies**. Only listed addresses
may set `X-Forwarded-For`/`X-Forwarded-Proto`. A request that came through a proxy which is not listed counts as
coming from the internet and is refused, even when the proxy runs on the server PC itself. The proxy must send
`X-Forwarded-Proto: https`, otherwise Vydo refuses internet clients (they must use HTTPS).

Caddy:

```
media.example.com {
    reverse_proxy 192.168.1.10:8420 {
        flush_interval -1
    }
}
```

nginx:

```
server {
    listen 443 ssl;
    server_name media.example.com;
    # ssl_certificate / ssl_certificate_key …
    client_max_body_size 20m;
    location / {
        proxy_pass http://192.168.1.10:8420;
        proxy_http_version 1.1;
        proxy_set_header Host $host;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto https;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";
        proxy_buffering off;
        proxy_read_timeout 3600s;
    }
}
```

Vydo uses the right-most `X-Forwarded-For` entry (the one your proxy added). Streaming needs buffering off and long
timeouts; the `Upgrade` headers carry the live event channel.

## Common obstacles (the wizard checks for these)

- **No DNS record / wrong address:** the name does not resolve, or points to a home-network address.
- **Port in use:** another program uses the HTTPS port; choose another and restart.
- **Router does not loop back:** opening your public address from inside your home fails although it works outside.
  Only the outside check is conclusive.
- **Double NAT:** two routers (e.g. the provider's router + your own). Forward on both, or put the provider's router in
  bridge/modem mode. Shown as a hint from the network path; not certain.
- **Carrier-grade NAT (CGNAT):** your provider shares one public address between customers (addresses in
  100.64.0.0/10 appear on the path). Port forwarding cannot work. See below.
- **IPv6 blocked by the router:** many home routers give every device a public IPv6 address but drop all inbound
  IPv6 connections. An AAAA record alone is then not enough: allow inbound TCP to the server's *stable* (not
  temporary) IPv6 address and HTTPS port in the router's IPv6 firewall. Many mobile networks are IPv6-only and reach
  IPv4 servers through translation, so either route works from phones once it is open.

## No port forwarding possible (CGNAT, restricted networks)

Options you run or subscribe to yourself — none is operated by the Vydo project:

- Ask your provider for a public IPv4 address (often free or cheap), or use IPv6 if both ends have it.
- A small VPS you control running a TCP/TLS pass-through tunnel (e.g. `frp` or `rathole`), with HTTPS still ending on
  your server: the VPS sees only encrypted traffic. Typical cost a few £/€ per month including several TB of traffic
  (a 1080p stream ≈ 2–3.6 GB per hour). End the tunnel at Vydo's **HTTPS** port (8443), never at 8420.
  If the tunnel program runs on the server PC, Vydo already treats everything from it as coming from the internet. If
  it runs on another machine at home, enter that machine's address under **Trusted reverse proxies**, otherwise its
  visitors look like people at home.
- Tailscale Funnel or similar third-party tunnels: free tiers exist, with bandwidth limits and the provider's terms;
  some (e.g. Cloudflare Tunnel) decrypt your traffic and restrict video. Read their privacy terms first.
- Household devices only: Tailscale on every device.

Vydo's apps treat any of these as just another verified route (they check the server's signed identity before using
it), and the server keeps enforcing permissions, folder shares, schedules and revocation on every route.

## Security notes

- Internet clients must use HTTPS; plain HTTP is accepted only from the home network and private VPN ranges.
- Administration and first-run setup stay on the home network unless you allow remote administration.
- Each person needs the "Outside the home" permission (on by default for guests, off for children).
- Remote streams count against the remote limits and use the remote quality setting.
