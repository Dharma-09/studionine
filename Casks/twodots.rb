cask "twodots" do
  version "0.7.5"
  sha256 "c31ac41c86f390af9262bca965c8fc699efa2917dec12ca00ff2ec9041a568cf"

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

  depends_on arch: :arm64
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
    TwoDots is free for 7 days, then US$2.99 once (or part of studio nine:
    US$9.99 until 7 January 2027, then US$19.99).
    It lives in the notch at the top of the screen and has no Dock icon.
  EOS
end
