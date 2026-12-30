# Optional external services

Vydo works without any of these. Each is off until the owner sets it up, and each needs the owner's own account or
credentials. No Vydo-operated service is required for discovery, sign-in, certificates or video.

| Service | What for | You supply | Data sent | If it is down |
| --- | --- | --- | --- | --- |
| **Point Atlas** (OpenID provider) | Optional sign-in for *household* accounts; optional directory entry | Issuer URL in `vydo.toml` (`[identity] issuer`), then register the server | Server name, public key, OAuth redirect URIs, TLS pin, the Point Atlas ids of linked household members; the public address only if you tick "Publish". **Never guests, guest e-mails, passwords, libraries or viewing data.** | Local sign-in, guests and playback keep working; Point Atlas sign-in is unavailable |
| **Let's Encrypt** | Trusted HTTPS certificate for your public name | Your name + port 443 forward; optional e-mail | Your domain name (public certificate logs) | The existing certificate keeps working until it expires; retries automatically |
| **Dynamic DNS provider** (any with an update URL) | Keeps your name pointing at a changing home address | The provider's update URL (stored encrypted) | A request from your home every 15 min (the provider sees your address) | The name may point to an old address until it recovers |
| **TMDB** and other metadata sources | Titles, artwork, cast | Your own API key | Search terms (titles/years) | No new metadata; playback unaffected |
| **Subtitle providers**: OpenSubtitles.com, SubDL, Wyzie Subs | Finding subtitles that are not in or next to your files | Your own free account/API key per provider (stored encrypted) | Title/year or series + episode, TMDB/IMDb id, the file's hash (OpenSubtitles), wanted languages | No new downloads; downloaded subtitles keep working |
| **Speech engine download** (github.com/ggml-org/whisper.cpp, huggingface.co) | Optional AI subtitles generated on the server | Nothing (you choose to download) | Only the download requests; **no audio ever leaves the server** | Already downloaded engine/model keep working |
| **IPTV providers** | Live TV and on-demand from **your own** subscription | Your provider's playlist/Xtream credentials (stored encrypted) | Your provider sees the server's requests | Live TV unavailable |
| **WireGuard VPN** (e.g. your VPN subscription) | Route an IPTV source through a VPN | Your WireGuard config (stored encrypted) | Provider traffic goes through your VPN | That source stops (fail closed) |
| **GitHub Releases** (update check) | Telling the owner and the apps that a newer Vydo exists | Nothing (on by default; Settings → Updates turns it off) | One request a day for the latest release; GitHub sees the server's public address | No update notices; everything else works |
| **Tailscale** | Private remote access for household devices | Your Tailscale account on the server and devices | Tailscale coordination metadata | Use another remote option |
| **Sunshine / Apollo + Moonlight** | PC Sharing (stream the server PC's monitors) | Install them yourself; optionally Apollo's login for monitor switching | Local only | PC Sharing unavailable |

Vydo supplies software only. It includes no media, channel lists or IPTV subscriptions; you are responsible for the
content you add and for the terms of the services you use.

## Subtitles

Vydo first uses subtitles inside your files and next to them (`Film.en.srt`). For more, the owner connects one or more
providers in **Settings → Server → Subtitles**, each with the owner's own free account: *Create free account* opens the
provider's sign-up page, you paste the key, and *Verify connection* makes a real request from your server; nothing is
saved unless the provider accepts it. Vydo has no shared account and never pays for, shares or rotates keys; each
provider's free limits apply to your server (OpenSubtitles about 20 downloads a day, Wyzie 1,000 requests a day, SubDL
its own daily limits). Providers are tried in the order you set. With *Find subtitles automatically* on, a title
without subtitles in the viewer's language is searched once a week at most, and only a confident match (same file
hash or near-identical release name) is kept; anything less is left for the viewer to choose.

**AI subtitles (optional).** In the same place the owner can let the server write subtitles from a film's audio with
whisper.cpp. It is off until you turn it on. On Windows x64 *Download engine and model* fetches whisper.cpp 1.9.2
(about 8 MB) and a speech model (Base: 148 MB; up to 1.6 GB for Large v3 Turbo), each checked against a fixed SHA-256
before use and stored in `<data dir>/ai`. On Linux/macOS, or for a GPU build, install whisper.cpp yourself and enter
the path to `whisper-cli` (and optionally your own model file). Owners then see *Generate (AI)* when adding subtitles
to a title; generation runs one file at a time at the lowest processor priority and can be cancelled. Results are
shared like any other subtitle and always labelled "Generated (AI)", because they can contain mistakes. *in English*
translates speech in another language into English subtitles. Measured speed with the Base model (8 threads, Ryzen 7
5700X3D, clear speech): a 10½-minute file in 36 seconds; larger models are several times slower without a GPU build.

## Audio-track languages (optional)

Many files label their audio tracks "Unknown". Vydo can identify the spoken language locally: it cuts three
25-second samples (at 20, 45 and 70 % of the file) with FFmpeg and runs only the language-identification step of
OpenAI's Whisper **tiny** model on them. Nothing is transcribed and no audio leaves the server.

- Needs Python with PyTorch and Transformers. The server looks for `VYDO_LANGID_PYTHON`, then
  `%USERPROFILE%\Miniconda3\python.exe`, then `python` on `PATH`. The model goes in `<data dir>/models/whisper-tiny`.
- A language is accepted when its averaged probability over the speech samples is at least 0.70; otherwise the track
  stays "could not tell". Results are stored per file and stream, shown as "English (detected)", and discarded when
  the file changes. Hand corrections always win. Files and their tags are never modified.
- Run it from a title's page (Audio languages → Identify), from the TV's long-press menu, or automatically when
  played (Settings → Audio-track languages; off by default, one title at a time, only while nothing is streaming).
  Expect roughly 10 seconds per episode, mostly for loading Python and the model.

## Point Atlas and guests

Point Atlas (if configured) is only an alternative sign-in for household accounts. Guest accounts are always local to
the server: e-mail and password are checked by the server, never sent to Point Atlas, and a guest account can never
be linked to Point Atlas. Turning Point Atlas off (empty `issuer`) changes nothing for guests.

## Google sign-in

Off in a new installation. It uses Point Atlas (point-atlas.io), a separate sign-in service. To offer it, the server's
owner adds these lines to `vydo.toml` in Vydo's data folder and restarts Vydo, then registers the server under
**Settings -> Google sign-in for this server**:

```toml
[identity]
issuer = "https://point-atlas.io/auth/oidc"
```

Point Atlas then learns your server's name, public key and addresses for returning from sign-in, and for each person
who uses it: their Google account's id, name and e-mail address. It never sees your libraries, what you watch, or guests.
Signing in proves who someone is; only an invitation from the server's owner gives access. Local accounts and guest
invitations work without any of this.
