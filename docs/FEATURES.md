# What Vydo can do

This page lists what Vydo can do, which app each feature works in, and anything extra it needs.

Vydo is software only. It does not include, sell or point you to any films, series, channels, books or subscriptions. You add your own files, and connect only services you already have the right to use.

**How to read the tables**

- **Web**: Vydo in a browser, served by your own server.
- **Windows viewer**: the Vydo Desktop app. It shows the same screens as the web version, with extras such as true full screen and support for more video formats.
- **Android TV**: Vydo TV, for Android TV and Google TV (Android 8 or later).
- **Android phone**: Vydo for phones and tablets (Android 8 or later).
- **Yes**, **No** or **Partly** says whether you can use the feature in that app. "Server admin page" means the administrator's pages, opened in a browser or the Windows viewer.

There is no iPhone, iPad, Apple TV, Mac, Samsung or LG app. Those devices may be able to use the web version.

## What you need

| You need | For | Without it |
|---|---|---|
| A Windows 10 or 11 PC | Running the server | Windows is the tested platform. Linux and macOS are not supported yet |
| FFmpeg and FFprobe (free; the installer offers to fetch them) | Reading details of your files, converting, thumbnails, recording | Vydo cannot analyse files, so formats, tracks and lengths are unknown. Conversion, recording and previews do not work |
| Your own media files | Libraries | Libraries stay empty |

Everything below is optional.

| Optional extra | Adds | Without it |
|---|---|---|
| TMDB key (free, your own) | Fuller film and TV details, better artwork, film collections, episode casts, IMDb links | TV details come from TVmaze and film details from Wikidata and Wikipedia, with no key |
| NVIDIA graphics card | Converting video a device cannot play, and preparing converted copies | Files still play on devices that support them. Sound can still be converted |
| Your own IPTV subscription (M3U or Xtream), and an XMLTV guide if not included | Live TV, guide, catch-up, recording, on-demand | These sections stay hidden |
| WireGuard configuration from a VPN service | Sending a chosen TV provider through a VPN | Your normal connection is used |
| OpenSubtitles, SubDL or Wyzie account or key | Finding subtitles online | Subtitles in or beside your files still work, as does importing a file |
| whisper.cpp and a speech model (downloaded from Settings on Windows) | Writing subtitles from the sound, on your own PC | No generated subtitles |
| Python with PyTorch and Transformers, plus the Whisper "tiny" model | Working out the language of unlabelled audio tracks | You can set the language by hand |
| Python 3.9 or later | The Comics & Books plugin | The plugin does not run |
| A domain name, or a Tailscale account | Watching away from home | Vydo works on your home network only |
| Google sign-in service (hosted by Point Atlas), switched on in the server's settings file | "Sign in with Google" | Local accounts, invite codes and pairing codes all still work |
| Sunshine or Apollo on the server PC, and Moonlight on the viewing device | PC Sharing | The Monitor section stays hidden |

### What works with no keys or accounts

Libraries, folder browsing, playback, basic film and TV details, resume and watch history, subtitles stored with your files, Skip intro, Vydo Channels, viewing playlists, local accounts, guests, invite codes, phone remote control, downloads, themes and backups before updates. Some of these use the internet for free public information.

## Media libraries

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Film libraries | Yes | Yes | Yes | Yes |
| TV series libraries, with seasons, episodes and specials | Yes | Yes | Yes | Yes |
| Other videos | Yes | Yes | Yes | Yes |
| Music libraries | Partly: albums are listed but do not play | Partly: same as web | Partly: same as web | Partly: same as web |
| Several versions of one title | Yes | Yes | Yes | Partly: choose a file in Folders |
| Add, edit and scan libraries | Yes: server admin page | Yes: server admin page | No | No |

- One library can have several folders, and one folder can belong to several libraries.
- New files are noticed automatically, with a regular full check as a backstop (every 6 hours by default) and one about a minute after Vydo starts.
- Vydo only reads your media. The one exception is replacing originals, which is off unless you allow it (see Server administration).

## Details and artwork

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Posters, backdrops and descriptions | Yes | Yes | Yes | Yes |
| Cast and crew on title pages | Yes | Yes | Partly: provider titles only | Partly: while controlling a screen |
| Film series grouped together (needs TMDB) | Yes | Yes | No | No |
| Choose and order details sources, or add your own | Yes | Yes | No | No |
| Refresh details | Yes | Yes | No | No |
| Correct a wrong match by hand (needs TMDB) | Yes: administrators | Yes: administrators | No | No |

Vydo matches cautiously: a title it is unsure of keeps its own name and a frame from the video.

## Browsing and folders

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Home with Continue watching, Next up and new additions | Yes | Yes | Yes | Yes |
| Browse by genre | Yes | Yes | Yes | Yes |
| Sort by name, date added, year or rating | Yes | Yes | Yes | Yes |
| Filter by watched, in progress, 4K | Yes | Yes | Partly | No |
| Browse as folders and files, including unmatched files | Yes | Yes | Yes | Yes |
| Search your libraries | Yes | Yes | Yes | Yes |
| Search live channels and the guide | Yes | Yes | Yes | No |
| Search provider on-demand titles | Yes | Yes | Yes | Yes |
| Add or remove favourites | Yes | Yes | Yes | Partly: view only |
| Hide titles | Yes | Yes | Yes | No |
| Collections: create, fill and view | Yes | Yes | No | No |

## Playback

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Plays the original file when the device can | Yes: fewer formats | Yes | Yes | Yes |
| Automatic repackaging or sound conversion (FFmpeg) | Yes | Yes | Yes | Yes |
| Video conversion as a last resort (NVIDIA card) | Yes | Yes | Yes | Yes |
| Resume where you left off, on any device | Yes | Yes | Yes | Yes |
| Picture previews while seeking (FFmpeg) | Yes | Yes | Yes | Yes |
| Skip intro, recap and credits | Yes | Yes | Yes | No |
| Next episode plays automatically | Yes | Yes | Yes | Partly: viewing playlists only |
| Playback speed | Yes | Yes | Yes | No |
| Picture zoom and stretch | Yes | Yes | Yes | No |
| Stream information | Yes | Yes | Yes | No |
| Lower picture quality away from home | Yes: choose per device | Yes: choose per device | Partly: server default | Partly: server default |

- Intros and credits are found from chapters, or by comparing the sound of episodes in a season. No AI or online service is used.
- HDR and Dolby Vision depend on your device and screen.

## Subtitles and audio

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Choose the audio track | Yes | Yes | Yes | Yes |
| Text subtitles in or beside the file | Yes | Yes | Yes | Partly: when the original file plays directly |
| Picture subtitles (Blu-ray and DVD style) | No | No | Yes | Partly: when the original file plays directly |
| Subtitle size and style | Yes | Yes | Yes | No |
| Adjust subtitle timing | Yes | Yes | Yes | No |
| Adjust audio timing | Partly: later only | Partly: later only | Yes | No |
| Find subtitles online (provider account) | Yes | Yes | Yes | Yes |
| Import a subtitle file | Yes | Yes | No | No |
| Generate subtitles from the sound (whisper.cpp) | Yes: administrators | Yes: administrators | Partly: plays them | Partly: plays them |
| Set preferred languages | Yes | Yes | Yes | Partly: follows choices made elsewhere |
| Identify unlabelled audio languages (Python) | Yes: administrators | Yes: administrators | Yes: administrators | No |

Generated subtitles are made on your own PC, labelled "Generated (AI)", and can contain mistakes.

## Downloads

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Save films and episodes to watch offline | No | No | No | Yes |
| Save comics and books for offline reading (plugin) | No | No | Yes | Yes |

Downloads are full-size copies of the original file. The server owner decides who may download.

## Live TV, guide and recording

This section needs your own IPTV subscription, except for Vydo Channels.

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Watch live channels | Yes | Yes | Yes | Yes |
| TV guide | Yes | Yes | Yes | Partly: now, next and the coming hours |
| Catch-up, where your provider offers it | Yes | Yes | Yes | No |
| Multi-View: up to four channels at once (off until switched on) | Yes | Yes | Yes | No |
| Favourite channels | Yes | Yes | Yes | Partly: view only |
| Record a programme (FFmpeg) | Yes | Yes | Yes | No |
| Record every new episode of a series | Partly: server admin page | Partly: server admin page | No | No |
| Watch recordings | Yes | Yes | Yes | Yes |
| Delete recordings | Yes | Yes | No | No |
| Make your own channel lists | Yes | Yes | Partly: watch only | Partly: watch only |
| Share a channel list with everyone on the server | Yes | Yes | No | No |
| Provider films and series, with resume | Yes | Yes | Yes | Yes |
| Vydo Channels: round-the-clock channels from your own library | Yes | Yes | Partly: watch only | No |
| Pause or rewind live TV | No | No | No | No |

- Recordings and live channels are kept exactly as received, not converted.
- Every channel, recording and Multi-View screen can use one of your provider's allowed connections. Vydo shares a connection when it can.
- Vydo can use several subscriptions from one provider and share out their connections.
- A provider set to use a VPN stops if the VPN fails; it never falls back to your normal connection.
- Vydo Channels need no subscription, but the Live TV section only appears once a TV source has been added.

## People, guests and limits

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Household accounts with their own history | Yes | Yes | Yes | Yes |
| Age limit and profile PIN for each person | Yes: administrators set them | Yes: administrators set them | Applied | Applied |
| Switch profile without signing out | No | No | Yes | No |
| Join with an invite code | Yes | Yes | Yes | Yes |
| Invite people, choose their libraries and folders | Yes: administrators | Yes: administrators | No | No |
| Switch a guest off, sign them out or re-invite them | Yes | Yes | Yes | No |
| Set viewing hours for a guest's live TV | Yes | Yes | No | No |
| Let a guest watch along with your channel | Yes | Yes | Partly: guests watch | Partly: guests watch |
| Remembered-device PIN for guests | No: Windows viewer only | Yes | Yes | Yes |

- Roles are owner, administrator, household, guest and child. Everyone except administrators sees only the libraries they are given.
- A child account starts with library viewing and website tabs only: no live TV, on-demand or access away from home, unless you allow it.
- For children, the practical control is to give them a library holding only suitable titles. An age limit hides titles with a higher rating, but titles without a rating are still shown.
- On a shared TV, a child account or one with an age limit needs the PIN of a less limited profile to switch to it. Administrators set PINs in Settings, under People.
- Viewing hours apply to live TV and provider titles, not to your own libraries.
- Vydo does not send e-mail. You pass on the invite code, link or QR code yourself.

## Connecting and watching away from home

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Find the server on the home network | Not needed | Yes | Yes | Yes |
| Sign in by approving a short code | Partly: approves codes | Partly: approves codes | Yes | Yes |
| Set up a TV from your phone | No | No | Yes | Yes |
| Switch between home and away addresses by itself | No | Yes | Yes | Yes |
| Several servers in one app | No | Partly: one at a time | Partly: one at a time | Yes |
| Sign in with Google (if the owner set it up) | Yes | Yes | Yes | Yes |
| Set up remote access | Yes: administrators | Yes: administrators | No | No |

- Remote access is off to begin with. You can use a public web address with a free Let's Encrypt certificate, Tailscale, or your own reverse proxy.
- Vydo can open the port on your router for you (UPnP) and keep a dynamic DNS name up to date.
- Vydo has no relay service. If your internet provider does not allow incoming connections, use Tailscale.

## Second screen

Use your phone to follow or control a Vydo TV, Windows viewer or browser that is playing. The person at the screen must approve each phone.

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Be controlled by a phone | Yes | Yes | Yes | No |
| Act as the remote control | No | No | No | Yes |
| Send a title or channel to the screen, or queue it | Receives | Receives | Receives | Yes |
| Read recent dialogue and personal subtitles | No | No | No | Yes: your own libraries only |
| See the cast, with IMDb links (TMDB key) | No | No | No | Yes |
| Private listening through your phone | No | No | No | Yes: your own libraries only |
| Chromecast or AirPlay | No | No | No | No |

## Playlists and watch history

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Watch history | Yes | Yes | Yes | Yes |
| Mark as watched or unwatched | Yes | Yes | Yes | Partly: provider titles only |
| Viewing playlists: films and episodes in your chosen order | Yes | Yes | Yes | Yes |
| Build a playlist from a franchise | Yes | Yes | Yes | Yes |
| Keep a playlist updated with new titles | Yes | Yes | Yes | Yes |
| Import a playlist file | Yes | Yes | No | Yes |
| Use a Trakt or TMDB list as a watch order | Yes | Yes | Partly: lists added elsewhere | Yes |

- Franchises come from Wikidata, with no key. TMDB lists and film collections need a TMDB key.
- Trakt is used only to read watch-order lists. Vydo does not sign in to Trakt, and does not send your viewing history to it.

## Comics and books

This is an optional plugin that you copy into the server's plugins folder. It needs Python 3.9 or later on the server PC.

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Read your own CBZ, CBR, CB7, PDF and EPUB files and image folders | Yes | Yes | Yes | Yes |
| Shelves, series, bookmarks, notes and saved progress | Yes | Yes | Yes | Yes |

CBR and CB7 files also need the `bsdtar` tool, which Windows 10 and 11 include.

## PC Sharing and game streaming

PC Sharing shows a monitor of the server PC on another screen and lets you control it. Vydo starts and manages separate free programs: Sunshine or Apollo on the PC, and Moonlight on the viewing device.

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Start a stream from Vydo | No: shows instructions | Yes | Yes | No |
| Choose which monitor to show (Apollo login) | Yes | Yes | Yes | No |
| Stream quality settings | No | Yes | Partly: set in Moonlight | No |
| Give someone access for a limited time | Yes: owner only | Yes: owner only | No | No |

**Take care:** anyone you allow can see and control everything open on that monitor. Library limits do not apply.

## Website tabs

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Add websites and streaming services to the menu | Yes | Yes | Yes | Partly: open only |
| Open them inside Vydo | No: new browser tab | Yes: own window | Yes: with a remote-controlled pointer | No: opens your browser |

You need your own account for any service you open. Protected video may only play in the service's own app.

## Plugins

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Use full plugin pages | Yes | Yes | Yes | Yes |
| Use plugin links and simple pages | Yes | Yes | No | No |
| Review, enable and remove plugins | Yes: administrators | Yes: administrators | No | No |

A new plugin stays off until an administrator reviews and approves what it asks for. A recovery mode switches every plugin off. Only install plugins you trust.

## Themes

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Four presets, plus your own colours, fonts and spacing | Yes | Yes | No | No |
| Rearrange the menu, home screen and player | Yes | Yes | No | No |
| Import, export and share a theme between devices | Yes | Yes | No | No |

If a theme makes Vydo hard to use, press Ctrl+Alt+0 to return to the standard look.

## Server administration

| Feature | Web | Windows viewer | Android TV | Android phone |
|---|---|---|---|---|
| Processor, memory, graphics, storage and activity overview | Yes: server admin page | Yes: server admin page | No | No |
| See who is watching what | Yes: server admin page | Yes: server admin page | No | No |
| Logs, background jobs and signed-in devices | Yes: server admin page | Yes: server admin page | No | No |
| Prepare converted copies in advance (NVIDIA card) | Yes: server admin page | Yes: server admin page | Partly: pause and resume | No |
| Server updates: notify, download or install | Yes | Yes | No | No |
| Update the app itself | Not needed | Partly: links to the installer | Yes | Yes |
| Start with Windows | Yes | Yes | No | No |

- **Backups:** Vydo copies its database automatically before an update or database change. There is no button or timetable for backups, and no restore screen. To back up fully, stop the server and copy its data folder.
- Moving a backup to a different Windows PC means entering saved provider passwords again and re-pairing apps.
- **Updates** are signed, and checked before use. Vydo looks for them once a day unless you turn this off.
- Replacing originals with converted copies is off by default and needs typed confirmation. Originals can go to a Vydo trash first.
- A tray icon on the server PC starts, stops and restarts Vydo.

## Known limitations

- Music does not play in any app.
- HDR video cannot be converted for a screen without HDR.
- Picture subtitles cannot be drawn into the video for devices that do not support them.
- Video conversion uses NVIDIA cards only. AMD and Intel graphics are not used.
- There is one quality level per stream; it does not adjust itself as your connection changes.
- Live TV cannot be paused or rewound.
- Intro and credit times cannot be edited in any app yet.
- The phone app has no Skip intro, playback speed, picture-in-picture or recording controls.
- The Android apps are not in an app store, so you install them from the release files.
