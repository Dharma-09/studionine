cask "fader" do
  version "0.3.0"
  sha256 "a3443ca18c26b5ced86c4b2330511bf287ec864a702e0efd0d80b2c71f5465e0"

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
  EOS
end
