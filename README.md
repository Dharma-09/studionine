<p align="center">
  <img src="assets/studionine.png" width="128" alt="studio nine">
</p>

<h1 align="center">studio nine</h1>

<p align="center">
  <b>Small, focused Mac apps that each do one thing well.</b><br>
  Every app is free for 7 days. Then one licence key unlocks them all for <b>$9.99, once</b>, until 7 January 2027 (then $19.99). No subscription.
</p>

<p align="center">
  <a href="https://getstudionine.com"><img alt="Website" src="https://img.shields.io/badge/getstudionine.com-website-111?style=for-the-badge"></a>
  <a href="#-install-in-30-seconds"><img alt="Homebrew" src="https://img.shields.io/badge/brew-install-FBB040?style=for-the-badge&logo=homebrew&logoColor=white"></a>
  <a href="#-faq"><img alt="macOS 13+" src="https://img.shields.io/badge/macOS-13%2B-000?style=for-the-badge&logo=apple&logoColor=white"></a>
  <a href="#-pricing"><img alt="$9.99 for all apps until 7 January 2027" src="https://img.shields.io/badge/all%20apps-%249.99%20until%20Jan%207-2ea44f?style=for-the-badge"></a>
</p>

<p align="center">
  <a href="#-see-it-in-action">Demos</a> ·
  <a href="#-install-in-30-seconds">Install</a> ·
  <a href="#-which-app-do-i-need">Which app?</a> ·
  <a href="#-the-apps">The apps</a> ·
  <a href="#-free-and-open-source">Free apps</a> ·
  <a href="#-screenshots">Screenshots</a> ·
  <a href="#-pricing">Pricing</a> ·
  <a href="#-faq">FAQ</a>
</p>

<p align="center">
  💡 <b><a href="https://github.com/getstudionine/studionine/discussions/2">Tell us what to improve or add next</a></b> · ⭐ Like the apps? Star this repo to help others find them.
</p>

---

## 🎬 See it in action

<p align="center">
  <a href="https://getstudionine.com/twodots-video"><img src="https://getstudionine.com/assets/video/twodots-demo.jpg" alt="Watch the TwoDots demo video: music, shortcuts and a pet in the MacBook notch" width="820"></a><br>
  ▶️ <b><a href="https://getstudionine.com/twodots-video">Watch TwoDots turn the notch into something useful</a></b> · 1:40
</p>

<table>
  <tr>
    <td width="50%" valign="top">
      <a href="https://getstudionine.com/plume-video"><img src="https://getstudionine.com/assets/video/plume-film.jpg" alt="Watch the Plume demo video" width="400"></a><br>
      ▶️ <b><a href="https://getstudionine.com/plume-video">Plume</a></b> · 0:55<br>Calendar, notes and tasks in one calm app.
    </td>
    <td width="50%" valign="top">
      <a href="https://getstudionine.com/cubby-video"><img src="https://getstudionine.com/assets/video/cubby-tour.jpg" alt="Watch the Cubby demo video" width="400"></a><br>
      ▶️ <b><a href="https://getstudionine.com/cubby-video">Cubby</a></b> · 1:32<br>See what fills your disk and clear it safely.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <a href="https://getstudionine.com/echolock-video"><img src="https://getstudionine.com/assets/video/echolock-demo.jpg" alt="Watch the Echolock demo video" width="400"></a><br>
      ▶️ <b><a href="https://getstudionine.com/echolock-video">Echolock</a></b> · 0:28<br>Free. Locks your Mac when you walk away.
    </td>
    <td width="50%" valign="top">
      <a href="https://getstudionine.com/contour-video"><img src="https://getstudionine.com/assets/video/contour-demo.jpg" alt="Watch the Contour demo video" width="400"></a><br>
      ▶️ <b><a href="https://getstudionine.com/contour-video">Contour</a></b> · 0:29<br>Free. Trackpad edges as volume and brightness.
    </td>
  </tr>
</table>

Also: ▶️ [Fader](https://getstudionine.com/fader-video) (0:15), a volume knob for every app. The videos have no sound. [See them all](https://getstudionine.com/videos).

## ⚡ Install in 30 seconds

```sh
brew tap getstudionine/studionine https://github.com/getstudionine/studionine
brew trust getstudionine/studionine     # newer Homebrew asks you to trust a tap once
brew install --cask studionine      # the launcher: installs, updates and unlocks every app
```

<details>
<summary><b>Rather pick apps one by one?</b> Click for the one-line install of everything.</summary>

```sh
brew install --cask twodots panes magic-cursor hush cubby glint plume cooper foyer
```

Keep them current with `brew upgrade --cask`. Homebrew quits an app before it upgrades it, so nothing is replaced while it runs.

</details>

## 🧭 Which app do I need?

Open the question that sounds like you.

<details>
<summary>🎵 <b>“My MacBook notch is wasted space.”</b> → <b>TwoDots</b></summary>

Music, your day, timers, files and Claude Code live around the notch. Hover to open, click to play, drop files on it.

`brew install --cask twodots`
</details>

<details>
<summary>🪟 <b>“I keep dragging windows around by hand.”</b> → <b>Panes</b></summary>

Snap, tile and arrange windows by dragging, with shortcuts or from saved templates.

`brew install --cask panes`
</details>

<details>
<summary>✍️ <b>“I copy text into another app just to fix or translate it.”</b> → <b>Magic Cursor</b></summary>

Select any text and a small bar appears with actions that fit it, plus Claude to fix, rewrite or translate in place.

`brew install --cask magic-cursor`
</details>

<details>
<summary>🤫 <b>“My menu bar is full of icons.”</b> → <b>Hush</b></summary>

Hide the icons you don't need and bring them back with a click or <kbd>⌃</kbd><kbd>⌥</kbd><kbd>H</kbd>.

`brew install --cask hush`
</details>

<details>
<summary>💾 <b>“My disk is full and I don't know why.”</b> → <b>Cubby</b></summary>

See what fills your disk and get room back safely. Everything it removes goes to the Trash first.

`brew install --cask cubby`
</details>

<details>
<summary>📸 <b>“I need screenshots, scrolling captures or a quick recording.”</b> → <b>Glint</b></summary>

Area, window, scrolling page, timer, text from the screen and video, each one shortcut away.

`brew install --cask glint`
</details>

<details>
<summary>🗓️ <b>“My calendar, notes and tasks are in three apps.”</b> → <b>Plume</b></summary>

One calm app for your week: type events in plain words, Notion-style pages, tasks, a typewriter mode, connections to your calendars, Slack and AI tools, and Plume AI that sets up meetings with a call link and shows Join in your menu bar.

`brew install --cask plume`
</details>

<details>
<summary>🧊 <b>“I want a nicer Dock.”</b> → <b>Cooper</b></summary>

A glass dock that replaces the Mac's own: groups that open as stacks, magnification, and every setting you want.

`brew install --cask cooper`
</details>

<details>
<summary>📥 <b>“My Downloads folder is a mess.”</b> → <b>Foyer</b></summary>

Files sort themselves as they land, plain words find any of them, and one click clears what you no longer need. Undo anything.

`brew install --cask foyer`
</details>

## 📦 The apps

| | App | What it does | Install |
|:-:|---|---|---|
| <img src="assets/studionine.png" width="40"> | **studio nine** | The launcher. Install, update and unlock every app in one place. Free. | `brew install --cask studionine` |
| <img src="assets/notch.svg" width="40"> | **TwoDots** | Turns the MacBook notch into a home for music, your day, files and Claude Code. | `brew install --cask twodots` |
| <img src="assets/panes.svg" width="40"> | **Panes** | Snap, tile and arrange your windows by dragging, with shortcuts or from templates. | `brew install --cask panes` |
| <img src="assets/quickact.svg" width="40"> | **Magic Cursor** | Select any text and a small bar appears with actions that fit it, plus Claude to fix, rewrite or translate. | `brew install --cask magic-cursor` |
| <img src="assets/hush.svg" width="40"> | **Hush** | Quiet your menu bar. Hide the icons you don't need and bring them back with a click or ⌃⌥H. | `brew install --cask hush` |
| <img src="assets/cubby.svg" width="40"> | **Cubby** | See what fills your disk and get room back safely. Everything it removes goes to the Trash first. | `brew install --cask cubby` |
| <img src="assets/glint.svg" width="40"> | **Glint** | Every capture mode one shortcut away: area, window, scrolling, timer, text and video. | `brew install --cask glint` |
| <img src="assets/plume.svg" width="40"> | **Plume** | Your calendar, notes and tasks in one calm app, with Plume AI that sets up meetings and puts Join in your menu bar. | `brew install --cask plume` |
| <img src="assets/cooper.svg" width="40"> | **Cooper** | A glass dock that replaces the Mac's own: groups that open as stacks, magnification, and every setting you want. | `brew install --cask cooper` |
| <img src="assets/foyer.svg" width="40"> | **Foyer** | Finds any file, app or setting with one shortcut, sorts your Downloads folder as files land, and clears what you no longer need. | `brew install --cask foyer` |

More are on the way.

### How the launcher works

```mermaid
flowchart LR
    A["brew install --cask studionine"] --> B["studio nine launcher"]
    B -->|Install| C["Any app, verified"]
    B -->|Update| D["Quits the app, swaps it in, reopens it"]
    B -->|Unlock| E["One key: SN9-…"]
    E --> F["Every app, now and later"]
```

## 🎁 Free and open source

Three small apps from studio nine, free for everyone and MIT licensed.

| App | What it does | Install |
|---|---|---|
| **[Contour](https://github.com/getstudionine/contour)** | Slide along the trackpad's edges for volume, brightness and keyboard light, double-tap corners, and give each app its own edges. | `brew install --cask contour` |
| **[Echolock](https://github.com/getstudionine/echolock)** | Locks your Mac when you walk away, by listening to the echo of a tone too high to hear. No camera, no Bluetooth. | `brew install --cask echolock` |
| **[Fader](https://github.com/getstudionine/fader)** | A volume knob for every app: volume 0–200%, mute and EQ per app, output switching, and Music and Spotify controls. Needs macOS 14.2. | `brew install --cask fader` |

## 🖼️ Screenshots

Click any app to open its screenshot.

<details open>
<summary><b>The launcher:</b> every app, installed and updated in one place.</summary>
<br>
<img src="assets/shots/launcher.png" alt="The studio nine launcher" width="820">
</details>

<details>
<summary><b>Plume:</b> today and the next two weeks, tasks beside them.</summary>
<br>
<img src="assets/shots/plume.png" alt="Plume Upcoming" width="820">
</details>

<details>
<summary><b>TwoDots:</b> the bar round the MacBook notch.</summary>
<br>
<img src="assets/shots/twodots-notch.png" alt="TwoDots in the notch" width="520">
</details>

<details>
<summary><b>Cubby:</b> what fills your disk, and what is safe to remove.</summary>
<br>
<img src="assets/shots/cubby.png" alt="Cubby Clean Up" width="820">
</details>

<details>
<summary><b>Hush:</b> a quiet menu bar, with focus, profiles and hot keys.</summary>
<br>
<img src="assets/shots/hush-settings.png" alt="Hush settings" width="820">
</details>

<details>
<summary><b>Panes:</b> gaps, snapping and the palette.</summary>
<br>
<img src="assets/shots/panes-settings.png" alt="Panes settings" width="820">
</details>

<details>
<summary><b>Magic Cursor:</b> the bar, shortcuts and smart tools.</summary>
<br>
<img src="assets/shots/magic-cursor-settings.png" alt="Magic Cursor settings" width="820">
</details>

## 💳 Pricing

| | Price | What you get |
|---|:-:|---|
| **Try** | Free | Every app works fully for its first 7 days. |
| **All apps** | **$9.99 once** until 7 January 2027, then $19.99 | One licence key unlocks every app, now and later. |
| **One app** | $2.99 once | A key for that app alone. |

Pay on the [website](https://getstudionine.com/buy.html) or from the launcher's checkout. A key works on one Mac at a time: using it on another Mac moves it there.

## ❓ FAQ

<details>
<summary><b>macOS says it can't open the app. What do I do?</b></summary>

The apps are not notarised by Apple yet, so macOS may block one the first time you open it. Open it once, then go to **System Settings › Privacy & Security** and click **Open Anyway**. Or, in Terminal:

```sh
xattr -dr com.apple.quarantine "/Applications/Hush.app"   # use the app's name
```
</details>

<details>
<summary><b>Will my Mac run it?</b></summary>

- **macOS 13 Ventura or later.** Hush, Cooper and Foyer need macOS 14 Sonoma or later, and Fader needs macOS 14.2.
- **Apple silicon** (M1 or later) for every app and the launcher. Intel Macs are not supported.

Homebrew checks both and tells you if an app won't run on your Mac.
</details>

<details>
<summary><b>How do updates work?</b></summary>

From the launcher, click **Update**: it quits the app, puts the new version in place, and opens it again if it was running. With Homebrew, run `brew upgrade --cask`.
</details>

<details>
<summary><b>Is it a subscription?</b></summary>

No. You pay once. The all-apps key also covers apps added later.
</details>

<details>
<summary><b>How do I uninstall?</b></summary>

```sh
brew uninstall --cask hush          # remove the app
brew uninstall --cask --zap hush    # also remove its settings and caches
```
</details>

## 📄 Licence

The [MIT licence](LICENSE) in this repository covers only the casks in `Casks/`, the scripts in `scripts/` and the workflows in `.github/workflows/`.

**The studio nine launcher and paid apps are not open source.** The MIT licence does not cover them, including the installers on this repository's Releases page. It also does not cover the studio nine and app names, logos, icons, screenshots or anything else in `assets/`. All rights to those are reserved.

Contour, Echolock and Fader are open source under the licences in their own repositories.

---

<p align="center">
  Made with care for the Mac · <a href="https://getstudionine.com">getstudionine.com</a>
</p>
