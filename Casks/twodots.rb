cask "twodots" do
  version "0.1.2"
  sha256 "2a6692f7575a5e0f281f58a2f3cbbf441530e3ab997433250935dc386f2aa182"

  url "https://github.com/Dharma-09/homebrew-studionine/releases/download/twodots-v#{version}/TwoDots-#{version}.dmg"
  name "TwoDots"
  desc "Notch app for music, calendar, tasks, timers, notifications and files"
  homepage "https://studionine.pages.dev/app.html?id=notch"

  # Each version's installer is a release of this tap, tagged twodots-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/homebrew-studionine"
    regex(/^twodots-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :monterey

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
    TwoDots is free for one day, then US$2.99 once.
    It lives in the notch at the top of the screen and has no Dock icon.

    TwoDots is not notarised by Apple yet, so macOS may block it without a word.
    If it does not appear, open it once, then go to System Settings >
    Privacy & Security and click Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine /Applications/TwoDots.app
      open /Applications/TwoDots.app
  EOS
end
