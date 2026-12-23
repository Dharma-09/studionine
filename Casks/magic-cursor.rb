cask "magic-cursor" do
  version "0.4.0"
  sha256 "805f96313a85b214071303463c944ed93b91f91569cc12ff0eb7047c26af2314"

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
  EOS
end
