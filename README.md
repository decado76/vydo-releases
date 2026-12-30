<p align="center"><img src="assets/vydo.svg" alt="Vydo" width="260"></p>

<h3 align="center">Your films, shows, live TV and books, from your own PC to every screen in the house.</h3>

<p align="center">
  <a href="https://github.com/decado76/vydo-releases/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/decado76/vydo-releases?label=download&color=F2B544"></a>
  <img alt="Windows 10 and 11" src="https://img.shields.io/badge/server-Windows%2010%20%7C%2011-2b2b2b">
  <img alt="Android TV and Google TV" src="https://img.shields.io/badge/TV-Android%20TV%20%7C%20Google%20TV-2b2b2b">
  <img alt="Android 8 or later" src="https://img.shields.io/badge/phone-Android%208%2B-2b2b2b">
  <img alt="Any browser" src="https://img.shields.io/badge/web-any%20modern%20browser-2b2b2b">
  <a href="LICENSE.md"><img alt="Free for noncommercial use" src="https://img.shields.io/badge/licence-free%20for%20noncommercial%20use-2b2b2b"></a>
</p>

<p align="center"><img src="assets/home.png" alt="Vydo's home screen in a browser" width="900"></p>

Vydo is a media server you run yourself. Install it on the Windows PC that holds your files, then watch in a browser, on
Android TV, on an Android phone or tablet, or with the Windows viewer. There is no subscription, no cloud account to
create and no paid tier.

> **Vydo is software only.** It does not include, sell or point you to any films, series, channels, books or
> subscriptions. You add your own files and connect only services you have the right to use.

## Download

Get everything from the **[latest release](https://github.com/decado76/vydo-releases/releases/latest)**.

| You want to | Download |
|---|---|
| **Start here:** run the server on your PC | `Vydo-Server-Windows-Setup-<version>.exe` |
| Watch on another Windows PC (no server needed there) | `Vydo-Viewer-Windows-Setup-<version>.exe` |
| Watch on Android TV, Google TV or NVIDIA Shield | `Vydo-Android-TV-<version>.apk` |
| Watch on an Android phone or tablet | `Vydo-Android-Mobile-<version>.apk` |
| Watch in a browser | Nothing: open your server's address |
| Read comics and books (optional) | `Vydo-Plugin-Comics-Books-<version>.zip` |

`SHA256SUMS.txt` lists the checksum of every file. See [Checking a download](docs/INSTALL.md#checking-a-download).

## Quick start

1. Run the server installer. If FFmpeg is missing, let it fetch that too: Vydo needs it to read and convert files.
2. Your browser opens `http://localhost:8420`. Create your administrator account.
3. Open `http://localhost:8420/admin`, choose **Libraries**, add the folder with your films or shows, and let Vydo scan it.
4. Press play.
5. On another device, install its app. It finds your server on the home network; type the code it shows into Vydo to
   let it in.

The [installation guide](docs/INSTALL.md) covers each step, and [watching away from home](docs/REMOTE-ACCESS.md) is
there when you want it.

## What it does

- **Libraries** of films and series, with posters and descriptions, several versions of a title, and search.
- **Folders:** browse your files as they are on disk, and play the ones Vydo has not recognised yet.
- **Plays the original file** wherever the device can, and converts only when it has to (with an NVIDIA graphics card).
- **Resume anywhere**, skip intros, next episode, audio and subtitle choice, seek previews.
- **Live TV from your own subscription** (M3U or Xtream): guide, catch-up, recording, up to four channels at once.
- **Your own 24/7 channels**, made from your library.
- **Family and guests:** separate histories, age limits, and access per library or folder.
- **Phone extras:** downloads for offline watching, and your phone as a remote control for the TV.
- **Comics and books**, **PC game streaming** through Sunshine or Apollo and Moonlight, **plugins** and **themes**.

Every feature, and which app has it, is in the **[feature list](docs/FEATURES.md)**.

<table>
<tr>
<td><img src="assets/folders.png" alt="Browsing a library as folders and files"></td>
<td><img src="assets/detail.png" alt="A title's page"></td>
</tr>
<tr>
<td><img src="assets/player.png" alt="The player"></td>
<td><img src="assets/tv-home.png" alt="Vydo on Android TV"></td>
</tr>
</table>

<sub>Real screens of Vydo with a demonstration library: the titles are invented and the pictures were generated.</sub>

## Which devices work

| Device | How | Status |
|---|---|---|
| Windows 10 or 11 PC (64-bit) | Server, Windows viewer, browser | Supported |
| NVIDIA Shield | Vydo TV | Supported; the main test device |
| Other Android TV and Google TV devices (Android 8+) | Vydo TV | Should work; tell us how yours does |
| Android phones and tablets (Android 8+) | Vydo for phones | Supported |
| Any device with a modern browser | Web | Supported; formats depend on the browser |
| Linux or macOS as the server | - | Not available |
| iPhone, iPad, Apple TV | - | No app. The web version may work in Safari; it is untested |
| Samsung, LG and Roku TVs | - | No app |

**The server PC** needs Windows 10 or 11 (64-bit) and FFmpeg. Playing files as they are takes very little power;
converting video needs an NVIDIA graphics card.

## Questions

**Does Vydo cost anything?** No. It is free for personal and other noncommercial use.

**Is it open source?** No. The source is not published here. [The licence](docs/LICENSING.md) says what you may do.

**Does Vydo send my data anywhere?** There is no analytics and no Vydo account. The server asks public sources for
film and TV details, and GitHub once a day for updates. [What is sent where](docs/INTEGRATIONS.md).

**Windows says "Windows protected your PC". Why?** The installers are not code-signed with a paid certificate, so
Windows does not know the publisher. Check the file's checksum, then choose *More info → Run anyway*.

**Does it start with Windows?** Only if you switch that on, in Settings → Server or from the tray icon.

**Can I watch away from home?** Yes, through your own web address, Tailscale or a reverse proxy. It is off until you
set it up. Vydo has no relay service of its own.

**Does it provide channels or films?** No.

## Help

- [Installation](docs/INSTALL.md) · [Apps](docs/APPS.md) · [Remote access](docs/REMOTE-ACCESS.md) ·
  [Optional services](docs/INTEGRATIONS.md) · [Comics and books](docs/COMICS-BOOKS.md)
- [Known issues](docs/KNOWN-ISSUES.md) · [Changelog](CHANGELOG.md) · [Roadmap](ROADMAP.md)
- Something broken, or an idea? [Open an issue](https://github.com/decado76/vydo-releases/issues/new/choose).
- Found a security problem? Please [report it privately](SECURITY.md).

## Licence

Copyright Duncan Howard. Free for noncommercial use under the [PolyForm Noncommercial License 1.0.0](LICENSE.md).
Vydo uses third-party components under their own licences: see [the notices](THIRD-PARTY-NOTICES.md).
