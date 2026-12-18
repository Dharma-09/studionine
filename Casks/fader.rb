cask "fader" do
  version "0.1.1"
  sha256 "2c2221e3b97ea57c2dcd2afc2e640ee0d2e4c4bcf26c32f058ac288bf5a17adf"

  url "https://github.com/Dharma-09/fader/releases/download/v#{version}/Fader-#{version}.dmg"
  name "Fader"
  desc "Per-app volume, mute and EQ, output switching and music controls"
  homepage "https://github.com/Dharma-09/fader"

  livecheck do
    url :url
    strategy :github_latest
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
