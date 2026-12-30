# Changelog

## 1.3.9

- New: **Fix match…** on a film's or series' page (administrators): search TMDB, pick the right title, or go back to
  automatic matching. Needs your own TMDB key.
- New: Settings → People has an **age limit** and a **profile PIN** for each person.
- New: create your own collections on the Collections page.
- Security: only the owner can now change, create or delete administrators, or set a PIN on their profiles. Before,
  one administrator could get into the owner's account that way.
- Security: visitors who come through a reverse proxy or tunnel on the server PC or the home network are treated as
  coming from the internet, also when that proxy is not listed under "Trusted reverse proxies". They could be taken for
  someone at home. **If you use a proxy, list its address there**, or it will be refused.
- Security: a child account, or one with an age limit, can switch to a less limited profile only with that profile's
  PIN. If your household shares a TV, set PINs in Settings → People.
- Security: first-run setup without the setup token only works from a browser on the server PC itself; cookies set over
  HTTPS are marked secure; guide addresses are shown without their password; plugin pages opened in a browser always
  stay in their sandbox; the Windows service can only be installed from Program Files and protects its data folder.
- The server can be installed on a PC that never had Vydo (before, it did not start there), and no longer needs
  Microsoft's Visual C++ files to be present.
- Updating the server no longer stops halfway when its tray icon takes a moment to close.
- TV: the Play button on the page of an "Other videos" title works.
- Comics & Books 1.0.5 reads your own files only: it has no online catalogue and no permission to use the network.
- The downloads have new names, for example `Vydo-Viewer-Windows-Setup-1.3.9.exe` for the Windows app. Updating from
  inside Vydo works as before.

## 1.3.8

- New files show up sooner. A folder that belongs to several libraries now updates all of them when something is added
  (only the first one was updated; the others waited for the scheduled scan, up to 6 hours). A download that had only
  just finished when its folder was scanned is looked at again a minute later instead of at the next scheduled scan.
  Whatever was added while Vydo was not running is found about a minute after it starts, instead of hours later.
  Files dated in the future are no longer ignored.
- Settings → Server has a **Start with Windows** switch, the same one as in the tray menu. It is off unless you switch it on.
- The scheduler can no longer fail to start when Vydo starts within minutes of the PC being switched on.
- Phone: deleting a download while it is being downloaded again no longer leaves the earlier copy on the phone.
- TV: for something played from Folders, Back returns straight to the file list, also while the controls are showing.

## 1.3.7

- Folders: explore the libraries you have access to as the folders and files they are kept in, on the web, Vydo TV and
  phones (sidebar "Folders" on web and TV, and a "Folders" button on every library). Files Vydo has not matched to a
  show or film yet are listed too, by their file name, and opening a file plays exactly that file. Its title page is
  one step away (info button; long press on TV). Each person sees only what they may play: libraries they were not
  given, folders not shared with them and titles above their rating limit do not appear, and nobody is shown where a
  library lies on the server.

## 1.3.6

- Plugins: `vydo.http.fetch` and `vydo.http.download` also return a few response headers (`x-cache`, `retry-after`,
  `x-ratelimit-limit`, `x-ratelimit-remaining`, `x-ratelimit-retry-after`, `age`), so a plugin can honour a
  service's own rate-limit times. Nothing else about the requests changed.
- TV: the main button of a plugin's page has the focus when the page opens.

## 1.3.5

- Plugin API 2 (docs/PLUGINS.md): plugins can bring a full interface of their own ("app pages": a folder of files,
  served under a short-lived address bound to the person), answer that interface through a new `http.request` hook
  (with file streaming and ranges), read folders an administrator gives them (read-only), make previews with Vydo's
  bounded image service, list people for sharing choices, download files, and stay running for background work.
- App pages get an origin of their own on a second port (Vydo's port + 1; HTTPS port + 1), separate from Vydo's,
  so they can use frames, workers and storage without any access to Vydo's.
- Vydo TV and Vydo for phones show plugin app pages (TV: sidebar; phone: More) in a generic plugin host: nothing is
  installed on the device, requests go through the app's own connection, Back and remote keys reach the page, and
  pages can keep titles for offline use.
- Plugin data now lives in `<data>/plugin-data/<id>/`, apart from the plugin's folder: updating a plugin by copying
  its folder over the old one keeps its data, and removing a plugin keeps its data unless you choose to delete it.
- New: the Comics & Books plugin, a reader for your own comics, manga and ebooks. Library folders are scanned with
  their subfolders, and new files show up on their own within a few minutes.
- Plugins can be allowed to contact more sites by an administrator (`vydo.http.hosts.*`), including servers on the
  home network; Vydo's own ports stay out of reach.

## 1.3.4

- Remote access opens its port on the home router automatically (UPnP): while remote access and HTTPS
  are on, Vydo asks the router to forward the HTTPS port to this PC, renews it every 20 minutes and removes it when
  the server stops. If another device already uses the port, a free one between 8444 and 8460 is used. Settings →
  Remote access shows the result in plain words and has a switch "Open the port on my router automatically
  (UPnP)" (on by default). An IP-address public address follows the router's address; a name you set is kept.
- Live TV: share your channel groups with everyone on the server. Each group you made has a switch "Share with
  everyone on this server"; others see it read-only with your name, and guests limited to certain groups still see
  only those. Shared groups never give anyone channels they could not already watch.
- Phone: Search also finds your TV provider's On Demand films and series (as the TV and web already did).

## 1.3.3

- Invite codes: inviting someone gives a short code such as K7QM-4PZX. They open Vydo (phone, TV or browser),
  choose the server, tap "I have an invite code", enter the code, the e-mail address they were invited with, a
  username and a password. They are told their details are kept on their friend's own server. No links or QR codes
  needed (they still work). Codes work once, expire, and lock after five wrong e-mail addresses.
- Phone: signing in with Google no longer stalls after approving in the browser; a waiting sign-in carries on
  when you return to Vydo, even if Android closed the app meanwhile.
- Sign-in wording says Vydo and Google everywhere (no more "Point Atlas"); the sign-in pages are Vydo-branded and
  approving a phone offers "Return to Vydo".

## 1.3.2

- Fixed text drawn on top of other text in lines with "·" separators (title details such as year, length and
  genre, sign-in status, guide details): the separators shared a name with the small status lights and were
  squeezed into dots.

## 1.3.1

- Updates without a GitHub account or token: official releases are published to the public repository
  decado76/vydo-releases (release files and the signed manifest only), which every server reads anonymously. The
  configuration's old update location (the private source repository) moves there automatically. Signatures and
  hashes are still checked before anything is used.
- scripts/publish-release.ps1 publishes a built release and checks anonymous access.

## 1.3.0

- Sign in with Google: Vydo's own Google sign-in (hosted on point-atlas.io, separate from Point Atlas accounts). All
  apps say "Sign in with Google"; invitations are matched to the Google-verified e-mail address.
- Settings sections open and close from their headings (web, desktop, TV, phone). They start closed, are remembered
  per person and device, and a section with a problem is flagged and opens when it needs attention.
- Tests for the four-library case (two granted to a member and a guest).

## 1.2.0

- Website tabs on Android TV: switch between normal remote navigation and a mouse pointer by holding Back (or
  pressing Menu). The pointer moves smoothly while a direction is held, OK clicks, pushing against an edge or
  Channel/Page up and down scroll, and the choice is remembered on that TV.
- The same folder can be part of several libraries (for example one library per person you share with, each with
  more, fewer or different folders). A folder is still listed only once within one library.
- Admin pages: choosing a folder with Browse no longer closes the library form; dialogs opened from another
  dialog now stack on top of it.
- Invitations open on the invited person's device (home-network or public address, never the owner's own
  loopback address) and work exactly once; libraries can be chosen when inviting.
- Library access is explicit: people other than administrators see only the libraries granted to them, checked
  on the server for every way content can be reached; playlists belong to the person who made them.
- Several IPTV subscriptions per provider, with connection slots shared out automatically.
- Plugins (docs/PLUGINS.md), themes and layouts (docs/THEMES.md).
- Lower idle and background resource use (IPTV refresh, scans, streaming, live audio).
- Updates from GitHub Releases: each release carries a manifest (`vydo-release.json`) listing every file with its
  SHA-256, signed with the publisher's Ed25519 key that Vydo has built in; nothing unsigned or altered is downloaded,
  served or installed. Stable and pre-release channels; settings off / notify (default) / download / install
  automatically; resumable downloads staged on the server; a copy of the database and settings before installing;
  installs wait while anything plays or records; update activity history.
- Apps download updates from their own server, check the signature and hash themselves, and hand the APK to
  Android's installer (GitHub builds). Google Play builds are a separate flavour that Google Play updates.
- Private repositories: no token in any app; an optional server-side GitHub token, stored encrypted.
- About page (web, TV, phone): version and build, repository, licence, third-party notices, and an optional donation
  link that the owner can set (none by default).
- `scripts/third-party-notices.ps1` generates the full third-party notices; `docs/RELEASES.md` documents releases;
  CI builds and tests the server, web app and Android apps.

## 1.0.0

See docs/release/RELEASE-NOTES-1.0.0.md and docs/SECURITY-REVIEW-1.0.md. In short: effective-access summary for
every guest; explicit home/away choice when inviting; second-screen approvals and PC Sharing shown per person with
clear warnings; revocation ends converted streams and private listening and the apps stop at once; fixes for
private-title leaks, provider-data SSRF, recording management by guests, capability links in the event feed,
internet password guessing, phone server switching by link and the desktop window's navigation and remembered PIN
keys; pre-migration database copies; `install-server.ps1`; release builds without local paths.

## 0.5.0 and earlier (before the first public release)

### Server
- Axum/Tokio HTTP server, SQLite (WAL) with versioned migrations, TOML configuration, structured logging, graceful
  shutdown; child FFmpeg processes bound to the server lifetime (Windows job object).
- Libraries for films, series, music and other videos: incremental scans, file watching, fingerprints, move
  detection, missing files, unavailable roots; robust real-world naming (specials, absolute numbering, split
  episodes, extras); FFprobe analysis including HDR10/HDR10+/HLG/Dolby Vision.
- Direct Play with byte-range streaming; compatibility engine with device profiles and device-reported
  capabilities; live remux, audio conversion and GPU (NVDEC → NVENC) conversion when needed.
- Smart optimisation: planner, verified NVENC conversions with pause/resume, load back-off and a conversion window;
  optional replacement of originals as a crash-safe transaction (backup or Vydo Trash).
- Metadata from TMDB (your own key) and free sources (TVmaze, Wikidata/Wikipedia); artwork cache, collections,
  fix-match; intro, recap and credits markers.
- Live TV from your own IPTV subscription: M3U, Xtream (live, films, series), XMLTV, guide, search, catch-up,
  HLS-aware relay with connection limits, timeshift, DVR (one-off, series and recurring rules), custom playlists and
  groups, Vydo Channels (24/7 channels from your library), optional per-source WireGuard VPN that fails closed.
- Large catalogues: FTS5 search, cursor paging, streamed imports, atomic guide generations (see TESTING.md).
- Languages: audio and subtitle preferences per person, exact track choices remembered per title, optional local
  detection of untagged audio-track languages.
- Subtitles: embedded and sidecar files, import, timing offsets, subtitle sites with the owner's own accounts
  (OpenSubtitles, SubDL, Wyzie), optional local AI subtitles (whisper.cpp).
- Seek-preview thumbnails (storyboards) generated once per file in the background.
- Accounts and access: Argon2id, hashed tokens, CSRF guard, rate limiting, device pairing, roles and per-person
  permissions, optional Point Atlas sign-in, guest accounts with folder shares, IPTV modes and viewing hours,
  immediate revocation.
- Remote access (off by default): signed server manifest and verified routes, HTTPS with Let's Encrypt (TLS-ALPN-01),
  trusted proxies, Tailscale listener, remote quality caps and limits, setup wizard with an outside check, dynamic DNS.
- PC Sharing with Sunshine/Apollo and Moonlight, with time-limited access for anyone but the owner.
- Windows service, per-user autostart, tray program, LAN discovery, embedded admin UI.
- Update checks: once a day against GitHub Releases (can be turned off); Settings, Vydo TV and the phone app say
  when a newer version exists. Nothing is downloaded or installed automatically.

### Apps
- Vydo Web (served by the server): home, libraries, detail pages, player with audio/subtitle choice and a scene
  picker for seeking, Live TV guide with preview and zapping, recordings, settings, sharing and remote-access setup.
- Vydo Desktop (Tauri 2): LAN discovery, device sign-in, measured decoder report so HEVC/AV1 and Dolby audio play
  directly, real fullscreen, PC Sharing through Moonlight.
- Vydo TV (Android TV): Compose for TV with Media3 hardware playback of everything the server offers, measured
  decoder/HDR/passthrough report, Netflix-style player with scene picker, Live TV, guide, catch-up, recordings,
  profiles, PC Sharing, setup from a phone.
- Vydo for phones (Android): the same server features on a touch UI, several servers, invitations, PIN sign-in,
  sign-in with a code, offline downloads, network-change recovery.
