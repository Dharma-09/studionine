cask "magic-cursor" do
  version "0.3.9"
  sha256 "2902b4fc98e160090a761a96f63a5d93f2f84453586ca74ca7bb640c6ff7a611"

  url "https://github.com/Dharma-09/studionine/releases/download/magic-cursor-v#{version}/MagicCursor-#{version}.dmg"
  name "Magic Cursor"
  desc "Select any text and a small bar appears with actions that fit it"
  homepage "https://getstudionine.com/app.html?id=quickact"

  # Each version's installer is a release of this tap, tagged magic-cursor-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^magic-cursor-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Magic Cursor.app"

  uninstall quit: "app.magiccursor.MagicCursor"

  zap trash: [
    "~/Library/Application Support/Magic Cursor",
    "~/Library/Caches/app.magiccursor.MagicCursor",
    "~/Library/Preferences/app.magiccursor.MagicCursor.plist",
  ]

  caveats <<~EOS
    Magic Cursor is free for 7 days, then US$2.99 once (or part of studio nine, US$9.99).
    It needs Accessibility access: System Settings > Privacy & Security > Accessibility.

    Magic Cursor is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Magic Cursor.app"
  EOS
end
