# Installing Vydo

## What you need

- A 64-bit Windows 10 or 11 PC that is on when you want to watch.
- About 1 GB of free space, more if you record TV. A solid-state drive is best for Vydo's own data.
- FFmpeg. The installer offers to fetch it with Windows' own package manager. To do it yourself, open a terminal and
  run `winget install Gyan.FFmpeg`.
- Optional: an NVIDIA graphics card, to convert video for devices that cannot play a file as it is.

You do not need administrator rights.

## 1. Install the server

1. Download `Vydo-Server-Windows-Setup-<version>.exe` from the
   [latest release](https://github.com/decado76/vydo-releases/releases/latest) and run it.
2. If Windows shows "Windows protected your PC", choose **More info → Run anyway**. The installer is not signed with a
   paid certificate; you can [check the download](#checking-a-download) first.
3. If you are asked about FFmpeg, choose **Yes**.
4. If Windows Firewall asks, allow Vydo on **private networks**. Your TV and phone need that to reach it.

Vydo starts, an icon appears by the clock, and your browser opens.

## 2. Create your account

At `http://localhost:8420` on the server PC, choose a user name and password. This account owns the server.

If you open Vydo from another device first, it asks for a setup token. The token is in `setup-token.txt` in
`%LOCALAPPDATA%\Vydo\server` on the server PC.

## 3. Add your media

1. Open the server page, `http://localhost:8420/admin`, choose **Libraries** and add one: a name, what it holds (films
   or TV), and one or more folders. Scanning, live TV sources and user accounts are managed on this page too.
2. Vydo scans it. Films and shows appear as they are found, and new files are noticed by themselves later.

Vydo reads your files and does not change them. Names like these are recognised best:

```
Films\Example Film (2020)\Example Film (2020).mkv
TV\Example Show (2021)\Season 01\Example Show S01E01.mkv
```

Something missing or named wrongly? **Folders** in the menu shows every file as it is on disk, and plays it. To put a
title right, open its page and choose **Fix match…** (needs a free TMDB key, see [Optional services](INTEGRATIONS.md)).

## 4. Watch on other devices

See [the apps](APPS.md). In short: install the app, let it find the server, and approve the code it shows.
In a browser on another device at home, open `http://<name or address of the server PC>:8420`.

## Start with Windows

Off unless you switch it on: **Settings → Server → Start with Windows**, or right-click the icon by the clock. Vydo then
starts when you sign in to Windows.

## Updating

**Settings → Updates** shows a new version and can download and install it. You can also run the new installer over the
old one. Vydo copies its database first; your libraries, accounts and settings stay.

To go back, run this in PowerShell:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "$env:LOCALAPPDATA\Programs\Vydo Server\install-server.ps1" -Rollback
```

It restores the previous version and, if the update changed the database, the copy made before it. Anything that
happened since the update, such as watch progress, is then lost.

## Backing up

Stop Vydo from its icon and copy the folder `%LOCALAPPDATA%\Vydo\server`. It holds accounts, history and settings, not
your media. On a different PC you will have to enter saved provider passwords again and pair your devices again.

## Removing Vydo

Windows **Settings → Apps → Vydo Server → Uninstall**. Your data folder is kept; delete `%LOCALAPPDATA%\Vydo\server`
yourself if you want it gone. Your media is never touched.

## Checking a download

Each release has a `SHA256SUMS.txt`. In PowerShell, in your downloads folder:

```powershell
Get-FileHash .\Vydo-Server-Windows-Setup-*.exe
```

The value must match the line for that file. Updates that Vydo installs itself are checked against a signed list.

## If something goes wrong

| What you see | Try |
|---|---|
| Nothing at `localhost:8420` | Right-click the icon by the clock and choose **Start server** |
| Films have no length or details, or will not convert | FFmpeg is missing: `winget install Gyan.FFmpeg`, then restart Vydo from its icon |
| A TV or phone cannot find the server | Same network? Then allow Vydo through Windows Firewall on private networks (TCP 8420, UDP 8421) |
| A file does not play in the browser | Browsers support fewer formats. Try the Windows viewer or a TV |
| Setup failed | The log is `%TEMP%\vydo-server-setup.log`; the server's own logs are in `%LOCALAPPDATA%\Vydo\server\logs` |

Still stuck? [Open an issue](https://github.com/decado76/vydo-releases/issues/new/choose). Remove names, addresses and
passwords from logs before you post them.
