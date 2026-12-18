cask "panes" do
  version "0.4.0"
  sha256 "d2e2d00c6b5200f0eedb8f6d4a747a039be643ff66820cc5a1098e75f637f0e8"

  url "https://github.com/Dharma-09/studionine/releases/download/panes-v#{version}/Panes-#{version}.dmg"
  name "Panes"
  desc "Snap, tile and arrange windows by dragging, with shortcuts or from templates"
  homepage "https://getstudionine.com/app.html?id=panes"

  # Each version's installer is a release of this tap, tagged panes-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^panes-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Panes.app"

  uninstall quit: "app.panes.Panes"

  zap trash: [
    "~/Library/Application Support/Panes",
    "~/Library/Caches/app.panes.Panes",
    "~/Library/Preferences/app.panes.Panes.plist",
  ]

  caveats <<~EOS
    Panes is free for 7 days, then US$2.99 once (or part of studio nine, US$9.99).
    It needs Accessibility access: System Settings > Privacy & Security > Accessibility.

    Panes is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Panes.app"
  EOS
end
