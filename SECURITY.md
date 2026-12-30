# Security

## Reporting a problem

Please do not open a public issue for a security problem. Use
[**Report a vulnerability**](https://github.com/decado76/vydo-releases/security/advisories/new) on this repository's
Security tab. Only the maintainer sees it. Say which version you use, what happens, and how to repeat it. Leave out
your own passwords, addresses and media.

Vydo is maintained by one person, so allow some days for an answer. Fixes go into the newest version only.

## How Vydo protects you

- Remote access is off until you switch it on. Until then Vydo answers your home network only.
- Internet visitors must use HTTPS, and server administration stays at home unless you allow otherwise.
- Passwords are stored as Argon2id hashes. Repeated wrong passwords, PINs and codes are slowed down and blocked.
- Saved provider passwords are encrypted with Windows' own protection.
- Library, folder and age limits are enforced by the server, not by the apps.
- Updates are installed only if a signed list, checked with a key built into Vydo, matches every file.

## Network ports

| Port | For | On by default |
|---|---|---|
| TCP 8420 | Web and apps on the home network | Yes |
| TCP 8421 | Plugin pages, kept apart from Vydo's own | Yes |
| UDP 8421 | Finding the server on the home network | Yes |
| TCP 8443 | HTTPS for watching away from home | No |

Never forward port 8420 to the internet. If you use a reverse proxy or tunnel, read
[the remote access guide](docs/REMOTE-ACCESS.md) first.

## Checking files

The public key that signs `vydo-release.json`:

```
0+UQUutFG5VJ50d4DtssZ6qc5AZ+rw10lGiX4/QGbdg=
```
