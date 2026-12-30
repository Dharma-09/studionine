cask "echolock" do
  version "0.3.2"
  sha256 "27b46b8426f3d45251e285825cb503c96f743ba71aa05942ea4ddc35663b13cd"

  url "https://github.com/getstudionine/studionine/releases/download/echolock-v#{version}/Echolock-#{version}.dmg"
  name "Echolock"
  desc "Locks the screen when you walk away, using an inaudible tone and its echo"
  homepage "https://getstudionine.com/app.html?id=echolock"

  # Each version's installer is a release of this tap, tagged echolock-v<version>.
  livecheck do
    url "https://github.com/getstudionine/studionine"
    regex(/^echolock-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Echolock.app"

  uninstall quit: "com.studionine.echolock"

  zap trash: "~/Library/Preferences/com.studionine.echolock.plist"

  caveats <<~EOS
    Echolock is free to use and open source.
    More Mac apps from studio nine: https://getstudionine.com
    Open it and click Calibrate. macOS asks for Microphone access; sound is
    analysed on your Mac and never recorded or sent.
  EOS
end
