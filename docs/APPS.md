# The apps

Every app connects to your own Vydo server, so [install that first](INSTALL.md). No app needs the server to be
installed on the same device.

## Android TV, Google TV and NVIDIA Shield

Android 8 or later. Vydo is not in an app store yet, so you install the file yourself:

1. On the TV, install a downloader app from its app store (for example "Downloader" or "Send files to TV").
2. Allow that app to install others: **Settings → Device Preferences → Security & restrictions → Unknown sources**
   (the exact words differ per device).
3. Fetch `Vydo-Android-TV-<version>.apk` from the
   [latest release](https://github.com/decado76/vydo-releases/releases/latest) and open it.
4. Open Vydo. It lists servers on your network and shows a code. On the server, approve it under
   **Settings → Devices**; or in Vydo for phones choose **More → Set up a TV**.

With a PC and `adb`: `adb install Vydo-Android-TV-<version>.apk`.

## Android phones and tablets

Android 8 or later. Open `Vydo-Android-Mobile-<version>.apk` on the phone and allow your browser to install it when
asked. Choose your server, then sign in or approve the code.

## Windows viewer (Vydo Desktop)

Run `Vydo-Viewer-Windows-Setup-<version>.exe` on any Windows 10 or 11 PC. It does not install a server. Compared
with a browser it adds real full screen, more video formats where your PC supports them, and PC Sharing.

## Browser

Open your server's address. Nothing to install.

## Joining somebody else's server

The owner sends you an invitation as a code, link or QR code. Open it on your phone or in a browser, or enter the code
in the app, and choose a password. Your account is kept on their server only.

## Updates

The apps tell you when your server has a newer version ready and hand it to Android's installer, which asks you first.
Each version installs over the last one and keeps you signed in.

**Coming from version 1.3.4 or earlier?** Those Android apps were signed with a temporary key. Uninstall them once,
install the new version and sign in again. Downloads kept on the phone have to be made again.
