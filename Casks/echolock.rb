cask "echolock" do
  version "0.1.1"
  sha256 "13be1130f6d3e6b82dc08b698a712794a97d8b439e9bc878874d9668aab8a4e3"

  url "https://github.com/Dharma-09/echolock/releases/download/v#{version}/Echolock-#{version}.dmg"
  name "Echolock"
  desc "Locks the screen when you walk away, using an inaudible tone and its echo"
  homepage "https://github.com/Dharma-09/echolock"

  livecheck do
    url :url
    strategy :github_latest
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
