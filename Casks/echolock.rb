cask "echolock" do
  version "0.3.0"
  sha256 "5a5eb910b785fb7bda8df2e04acfa2c93726e59934bdead307a00f75a9b8d5f2"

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
  EOS
end
