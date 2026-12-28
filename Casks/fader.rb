cask "fader" do
  version "0.3.1"
  sha256 "dc8665c2cd6a7979580c5c803fd36e5627421c7a700554743836566c21793074"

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

  depends_on arch: :arm64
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
