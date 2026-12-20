cask "cue" do
  version "0.3.3"
  sha256 "6ef6e8181d052dfb50a355cbaa2421860417e1aff31ff4c55fbfd97088bb85cd"

  url "https://github.com/Dharma-09/studionine/releases/download/cue-v#{version}/Cue-#{version}.dmg"
  name "Cue"
  desc "Keyboard launcher: apps, files, sums, units, commands and more from Option-Space"
  homepage "https://getstudionine.com/app.html?id=cue"

  # Each version's installer is a release of this tap, tagged cue-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^cue-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "Cue.app"

  uninstall quit: "com.studionine.cue"

  zap trash: [
    "~/Library/Application Support/Cue",
    "~/Library/Caches/com.studionine.cue",
    "~/Library/Preferences/com.studionine.cue.plist",
  ]

  caveats <<~EOS
    Cue is free for 7 days, then US$2.99 once (or part of studio nine, US$9.99).
    Press Option-Space to open Cue. It lives in the menu bar.

    Cue is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Cue.app"
  EOS
end
