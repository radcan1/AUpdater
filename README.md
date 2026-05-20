# Mac Updater

A simple, **VoiceOver-first** macOS app that keeps everything on your Mac up to
date from one window — Homebrew apps, Homebrew command-line tools, and Mac App
Store apps. It can also search for and install new apps, clean up old versions,
skip apps you'd rather leave alone, show download sizes, and show release notes.

It was built specifically to be easy to use with VoiceOver: every list row reads
as a single element, every action is available as a VoiceOver rotor action, and
there are no spinners, progress bars, or box-drawing layouts to get lost in.

---

## Accessibility

This app is designed around VoiceOver from the ground up.

- **One element per row.** Each app in the update list reads as a single item,
  e.g. *"microsoft-word. Cask. 16.108 to 16.109. Download size 380 megabytes.
  checked."* — no walking through five sub-elements per row.
- **Rotor actions on every row.** With VoiceOver focus on a row, press
  VO-Right-Arrow to reach its actions: **Toggle selection**, **Show release
  notes**, and **Always skip this app**.
- **Spoken status announcements.** The app speaks key milestones automatically —
  scan finished (with a count), each app as it starts upgrading, and the final
  result — so you don't have to hunt for a status field.
- **No spinners or TUIs.** All progress is plain text, streamed line by line.
- **Native password dialogs.** When admin rights are needed, the standard macOS
  authorization dialog is used, which VoiceOver reads cleanly.

## Features

- **Updates** — scans Homebrew formulae, Homebrew casks, and the Mac App Store;
  tick what you want and press Update Selected, or Update All.
- **Download sizes** — each row shows how big the update is; the footer shows the
  total of what you've selected.
- **Release notes** — open "What's New" for any update without leaving the app
  (from the App Store, GitHub releases, or the project's Homebrew metadata).
- **Install** — fuzzy-search Homebrew and the Mac App Store and install new apps.
- **Maintenance** — `brew cleanup`, `brew autoremove`, and detection of stale
  casks, with a "could free N GB" estimate.
- **Skip list** — permanently ignore apps you update by other means (it's saved
  across launches).

## Requirements

- macOS 13 (Ventura) or newer
- [Homebrew](https://brew.sh) — the package manager the app drives
- [`mas`](https://github.com/mas-cli/mas) for Mac App Store updates — install with
  `brew install mas`

If `mas` isn't installed, the app still works for Homebrew; it just skips the
App Store section.

---

## Install

### Option 1 — Download (recommended)

1. Go to the [Releases](../../releases) page and download `MacUpdater.zip` from
   the latest release.
2. Double-click the zip to unpack `MacUpdater.app`.
3. Drag `MacUpdater.app` into your `/Applications` folder.
4. Because the app isn't notarized by Apple, macOS quarantines it on download.
   Clear that with one command in Terminal (copy-paste the whole line):

   ```bash
   xattr -dr com.apple.quarantine /Applications/MacUpdater.app
   ```

5. Open it from your Applications folder. Done.

> Why the command? Apps distributed outside the App Store are blocked by
> Gatekeeper unless the developer pays for Apple notarization. Removing the
> quarantine flag tells macOS you trust this copy. For VoiceOver users this is
> usually easier than the right-click → Open → confirm dialog dance.

### Option 2 — Build from source

Requires Xcode command-line tools (`xcode-select --install`).

```bash
git clone https://github.com/radcan1/AUpdater.git
cd AUpdater
./build.sh
```

`build.sh` compiles the app, writes `MacUpdater.app` to your Desktop, ad-hoc
signs it, and opens it. Building locally means no Gatekeeper prompt at all.

---

## Usage

The window has three tabs (switch with the segmented control at the top):

- **Updates** — press **Check for Updates** (Cmd-R). Tick the rows you want and
  press **Update Selected** (Cmd-Return), or **Update All** (Cmd-Shift-A).
- **Install** — type a name, press **Search** (Cmd-Return), then press the
  Install button on a result.
- **Maintenance** — press **Scan** (Cmd-Option-R), tick what to remove, then
  **Clean Up Selected**.

There's also a **Skipped** button (top-right) to review and un-skip apps.

### Keyboard shortcuts

- Cmd-R — Check for Updates
- Cmd-Return — Update Selected / Search / Clean Up Selected
- Cmd-Shift-A — Update All (Updates tab)
- Cmd-A / (Deselect via button) — Select All
- Cmd-Shift-C — Copy log (in the log and release-notes sheets)

---

## How it works

Mac Updater is a thin, native front-end over tools you already trust:

- `brew update`, `brew outdated`, `brew upgrade` for Homebrew.
- `mas outdated`, `mas upgrade`/`mas install` for the Mac App Store.
- Download sizes come from the public Homebrew API and Apple's iTunes Lookup API.
- Release notes come from Apple's iTunes Lookup API, GitHub Releases, or Homebrew
  metadata.

Some Mac App Store updates require admin rights (macOS protects App Store apps).
For those, the app runs `mas` through the standard macOS authorization dialog so
the update completes without dropping you into Terminal.

## Privacy

Everything runs locally on your Mac. The only network requests are to Homebrew's
API and Apple's public lookup API to fetch update sizes and release notes — no
accounts, no telemetry, no analytics.

## Contributing

Issues and pull requests are welcome — especially accessibility improvements and
fixes for VoiceOver edge cases. The whole app is plain Swift (Cocoa + SwiftUI),
compiled with `swiftc` via `build.sh`; there is no Xcode project to open.

## License

[MIT](LICENSE).
