cask "fader" do
  version "0.2.2"
  sha256 "b5e48ee7163282ffb10aaf97eaf3deb36d609c0f371320f91b003c443bcf5d44"

  url "https://github.com/Dharma-09/studionine/releases/download/fader-v#{version}/Fader-#{version}.dmg"
  name "Fader"
  desc "Per-app volume, mute and EQ, output switching and music controls"
  homepage "https://getstudionine.com/app.html?id=fader"

  # Each version's installer is a release of this tap, tagged fader-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^fader-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "Fader.app"

  uninstall quit: "com.studionine.fader"

  zap trash: "~/Library/Preferences/com.studionine.fader.plist"

  caveats <<~EOS
    Fader is free to use and open source.
    More Mac apps from studio nine: https://getstudionine.com
    Fader needs macOS 14.2 or later. The first time you change an app's volume,
    macOS asks for Screen & System Audio Recording; sound is processed on your
    Mac and never recorded or sent.

    Fader is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Fader.app"
  EOS
end
