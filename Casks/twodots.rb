cask "twodots" do
  version "0.7.1"
  sha256 "178f365d20798b703a377e543076948f5fa8cb95994b161fe289b036b1c3dd58"

  url "https://github.com/Dharma-09/studionine/releases/download/twodots-v#{version}/TwoDots-#{version}.dmg"
  name "TwoDots"
  desc "Notch app for music, calendar, tasks, timers, notifications and files"
  homepage "https://getstudionine.com/app.html?id=notch"

  # Each version's installer is a release of this tap, tagged twodots-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^twodots-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "TwoDots.app"

  uninstall quit: "com.studionine.twodots"

  zap trash: [
    "~/.twodots",
    "~/Library/Application Support/TwoDots",
    "~/Library/Caches/com.studionine.twodots",
    "~/Library/Preferences/com.studionine.twodots.plist",
    "~/Library/WebKit/com.studionine.twodots",
  ]

  caveats <<~EOS
    TwoDots is free for 7 days, then US$2.99 once (or part of studio nine, US$9.99).
    It lives in the notch at the top of the screen and has no Dock icon.
  EOS
end
