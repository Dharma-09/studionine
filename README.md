<p align="center">
  <img src="assets/studionine.png" width="128" alt="studio nine">
</p>

<h1 align="center">studio nine</h1>

<p align="center">
  Small, focused Mac apps that do one thing well.<br>
  Every app is free for 7 days. Then one licence key unlocks them: <b>$9.99 for all of them</b>, or $2.99 for one.<br>
  No subscription.
</p>

<p align="center">
  <a href="https://getstudionine.com">Website</a> ·
  <a href="https://getstudionine.com/download.html">Download</a> ·
  <a href="https://getstudionine.com/buy.html">Buy</a>
</p>

---

## Install with Homebrew

```sh
brew tap dharma-09/studionine https://github.com/Dharma-09/studionine
brew trust dharma-09/studionine     # newer Homebrew asks you to trust a tap once
brew install --cask studionine      # the launcher: installs, updates and unlocks every app
```

Or install any app on its own:

```sh
brew install --cask panes magic-cursor hush cubby glint twodots plume cooper cue
```

Update everything with `brew upgrade --cask`. Check that your Mac can run an app under [Requirements](#requirements).

## The apps

| | App | What it does | Install |
|---|---|---|---|
| <img src="assets/studionine.png" width="40"> | **studio nine** | The launcher. Install, update and unlock every app in one place. Free. | `brew install --cask studionine` |
| <img src="assets/notch.svg" width="40"> | **TwoDots** | Turns the MacBook notch into a home for music, your day, files and Claude Code. | `brew install --cask twodots` |
| <img src="assets/panes.svg" width="40"> | **Panes** | Snap, tile and arrange your windows by dragging, with shortcuts or from templates. | `brew install --cask panes` |
| <img src="assets/quickact.svg" width="40"> | **Magic Cursor** | Select any text and a small bar appears with actions that fit it, plus Claude to fix, rewrite or translate. | `brew install --cask magic-cursor` |
| <img src="assets/hush.svg" width="40"> | **Hush** | Quiet your menu bar. Hide the icons you don't need and bring them back with a click or ⌃⌥H. | `brew install --cask hush` |
| <img src="assets/cubby.svg" width="40"> | **Cubby** | See what fills your disk and get room back safely. Everything it removes goes to the Trash first. | `brew install --cask cubby` |
| <img src="assets/glint.svg" width="40"> | **Glint** | Every capture mode one shortcut away: area, window, scrolling, timer, text and video. | `brew install --cask glint` |
| <img src="assets/plume.svg" width="40"> | **Plume** | A calm calendar in your menu bar: type events in plain words, see your week, and get a short briefing each morning. | `brew install --cask plume` |
| <img src="assets/cooper.svg" width="40"> | **Cooper** | A glass dock that replaces the Mac's own: groups that open as stacks, magnification, and every setting you want. | `brew install --cask cooper` |
| <img src="assets/cue.svg" width="40"> | **Cue** | Press ⌥Space to open apps, find files, do sums, convert units and run commands, all from the keyboard. | `brew install --cask cue` |

More are on the way.

## Free and open source

Three small apps from studio nine, free for everyone and MIT licensed.

| App | What it does | Install |
|---|---|---|
| **[Contour](https://github.com/Dharma-09/contour)** | Slide along the trackpad's edges for volume, brightness and keyboard light, double-tap corners, and give each app its own edges. | `brew install --cask contour` |
| **[Echolock](https://github.com/Dharma-09/echolock)** | Locks your Mac when you walk away, by listening to the echo of a tone too high to hear. No camera, no Bluetooth. | `brew install --cask echolock` |
| **[Fader](https://github.com/Dharma-09/fader)** | A volume knob for every app: volume 0–200%, mute and EQ per app, output switching, and Music and Spotify controls. Needs macOS 14.2. | `brew install --cask fader` |

## Screenshots

**The launcher:** every app, installed and updated in one place.

<img src="assets/shots/launcher.png" alt="The studio nine launcher" width="820">

**TwoDots:** the bar round the MacBook notch.

<img src="assets/shots/twodots-notch.png" alt="TwoDots in the notch" width="520">

**Cubby:** what fills your disk, and what is safe to remove.

<img src="assets/shots/cubby.png" alt="Cubby Clean Up" width="820">

**Hush:** a quiet menu bar, with focus, profiles and hot keys.

<img src="assets/shots/hush-settings.png" alt="Hush settings" width="820">

**Panes:** gaps, snapping and the palette.

<img src="assets/shots/panes-settings.png" alt="Panes settings" width="820">

**Magic Cursor:** the bar, shortcuts and smart tools.

<img src="assets/shots/magic-cursor-settings.png" alt="Magic Cursor settings" width="820">

## Pricing

- **Free for 7 days.** Every app works fully for its first 7 days.
- **All apps, $9.99 once.** One licence key unlocks every app, now and later.
- **One app, $2.99 once.** A key for that app alone.

Pay on the [website](https://getstudionine.com/buy.html) or from the launcher's checkout. A key works on one Mac at a time: using it on another Mac moves it there.

## First launch

The apps are not notarised by Apple yet, so macOS may block one the first time you open it. Open it once, then go to **System Settings > Privacy & Security** and click **Open Anyway**. Or, in Terminal:

```sh
xattr -dr com.apple.quarantine "/Applications/Hush.app"   # use the app's name
```

## Requirements

- **macOS 13 Ventura or later.** Cooper and Cue need macOS 14 Sonoma or later, and Fader needs macOS 14.2.
- **Apple silicon** for Panes, Magic Cursor, Hush, Cubby and Glint. The launcher, TwoDots, Plume, Cooper and Cue also run on Intel Macs.

Homebrew checks both and tells you if an app won't run on your Mac.

## Uninstall

```sh
brew uninstall --cask hush          # remove the app
brew uninstall --cask --zap hush    # also remove its settings and caches
```
