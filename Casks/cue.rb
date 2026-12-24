cask "cue" do
  version "0.3.6"
  sha256 "682d35780c7f591a415ca4ad4e98203f6063610f724885f97b810d8876e6d5a6"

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

  # Foyer took its place in studio nine. Cue still works for everyone who has it; it gets no new versions.
  deprecate! date: "2026-12-24", because: :discontinued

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
  EOS
end
