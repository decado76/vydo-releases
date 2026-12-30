# Comics and books

An optional plugin for reading your own CBZ, CBR, CB7, PDF and EPUB files, with shelves, bookmarks and progress that
follows you between devices.

1. Install Python 3.9 or later on the server PC: `winget install Python.Python.3.12`. Restart Vydo from its icon
   afterwards.
2. Download `Vydo-Plugin-Comics-Books-<version>.zip` from the
   [latest release](https://github.com/decado76/vydo-releases/releases/latest).
3. Extract it into the `plugins` folder inside Vydo's data folder, `%LOCALAPPDATA%\Vydo\server\plugins`, so that you
   have `plugins\comics-books\plugin.json`.
4. In Vydo open **Settings → Plugins**, look at what the plugin asks for, and enable it.
5. Open **Comics & Books** in the menu and choose the folders that hold your comics and books.

To update it, extract the new version over the old one. Shelves and progress are kept elsewhere and stay.

The plugin reads your own files. It does not search or download from the internet, and no comics or books come with it.
Plugins are programs that run on your PC, so install only ones you trust.
