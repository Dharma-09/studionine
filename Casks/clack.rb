cask "clack" do
  version "1.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/Dharma-09/studionine/releases/download/clack-v#{version}/Clack-#{version}.dmg"
  name "Clack"
  desc "Mechanical keyboard and mouse sounds for every keystroke, with no delay"
  homepage "https://getstudionine.com/app.html?id=keyclick"

  # Each version's installer is a release of this tap, tagged clack-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^clack-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "Clack.app"

  uninstall quit: "com.studionine.clack"

  zap trash: [
    "~/Library/Application Support/Clack",
    "~/Library/Caches/com.studionine.clack",
    "~/Library/Preferences/com.studionine.clack.plist",
  ]

  caveats <<~EOS
    Clack is free for 7 days, then US$2.99 once (or part of studio nine, US$9.99).
    It lives in the menu bar and has no Dock icon. macOS asks once for Input
    Monitoring, so Clack hears which key went down; it never sees what you type.

    Clack is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Clack.app"
  EOS
end
