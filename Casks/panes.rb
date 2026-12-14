cask "panes" do
  version "0.1.0"
  sha256 "7263f92b311aa422789c9fc1de23353f3ad1925c9aaafb456a93d21f56edeac3"

  url "https://github.com/Dharma-09/homebrew-studionine/releases/download/panes-v#{version}/Panes-#{version}.dmg"
  name "Panes"
  desc "Snap, tile and arrange windows by dragging, with shortcuts or from templates"
  homepage "https://studionine.pages.dev/app.html?id=panes"

  # Each version's installer is a release of this tap, tagged panes-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/homebrew-studionine"
    regex(/^panes-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "Panes.app"

  uninstall quit: "app.panes.Panes"

  zap trash: [
    "~/Library/Application Support/Panes",
    "~/Library/Caches/app.panes.Panes",
    "~/Library/Preferences/app.panes.Panes.plist",
  ]

  caveats <<~EOS
    Panes is free for one day, then US$2.99 once (or part of studio nine, US$9.99).
    It needs Accessibility access: System Settings > Privacy & Security > Accessibility.

    Panes is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Panes.app"
  EOS
end
