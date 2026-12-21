cask "echolock" do
  version "0.2.3"
  sha256 "0b716961fbf9270e0748eac3d774b8b6a14a76c4b1136715ceaec9672edff666"

  url "https://github.com/Dharma-09/studionine/releases/download/echolock-v#{version}/Echolock-#{version}.dmg"
  name "Echolock"
  desc "Locks the screen when you walk away, using an inaudible tone and its echo"
  homepage "https://getstudionine.com/app.html?id=echolock"

  # Each version's installer is a release of this tap, tagged echolock-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^echolock-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "Echolock.app"

  uninstall quit: "com.studionine.echolock"

  zap trash: "~/Library/Preferences/com.studionine.echolock.plist"

  caveats <<~EOS
    Echolock is free to use and open source.
    More Mac apps from studio nine: https://getstudionine.com
    Open it and click Calibrate. macOS asks for Microphone access; sound is
    analysed on your Mac and never recorded or sent.

    Echolock is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Echolock.app"
  EOS
end
