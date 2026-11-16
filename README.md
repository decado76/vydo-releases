# Vydo releases

Official release downloads for **Vydo**, a self-hosted media server for films, TV and live TV, with apps for
Windows, Android TV and Android phones.

This repository contains **release files only** (see [Releases](../../releases)); it has no source code. Vydo servers
check it automatically for updates: no GitHub account or access token is needed.

## Files in each release

| File | For |
|---|---|
| `Vydo-Server-<version>-Windows-x64-Setup.exe` | Vydo Server for Windows |
| `Vydo-TV-<version>-AndroidTV.apk` | Vydo TV for Android TV / Google TV / NVIDIA Shield |
| `Vydo-Phone-<version>-Android.apk` | Vydo for Android phones |
| `Vydo-Desktop-<version>-Windows-x64-Setup.exe` | Vydo Desktop for Windows |
| `vydo-release.json`, `vydo-release.json.sig` | Signed list of every file with its size and SHA-256 |

## Verification

Vydo uses a release only if `vydo-release.json` is signed (Ed25519) by a key built into Vydo, and every file matches
the size and SHA-256 listed there. A file that is altered, or a release that is not signed with that key, is never
downloaded to your devices or installed.

Public key (base64):

```
0+UQUutFG5VJ50d4DtssZ6qc5AZ+rw10lGiX4/QGbdg=
```

## Licence

Vydo is free for noncommercial use under the PolyForm Noncommercial License 1.0.0. Third-party notices are included
with each installation (About → Third-party notices).
