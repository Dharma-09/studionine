cask "hush" do
  version "0.9.5"
  sha256 "af5ccd4fd6544a76ecc1d69650a86f9716785a011a85426ee1139cf295ab7276"

  url "https://github.com/Dharma-09/studionine/releases/download/hush-v#{version}/Hush-#{version}.dmg"
  name "Hush"
  desc "Hide the menu bar icons you don't need and bring them back with a click"
  homepage "https://getstudionine.com/app.html?id=hush"

  # Each version's installer is a release of this tap, tagged hush-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^hush-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Hush.app"

  uninstall quit: "com.studionine.hush"

  zap trash: [
    "~/Library/Application Support/Hush",
    "~/Library/Caches/com.studionine.hush",
    "~/Library/Preferences/com.studionine.hush.plist",
  ]

  caveats <<~EOS
    Hush is free for 7 days, then US$2.99 once (or part of studio nine, US$9.99).
    It lives in the menu bar and has no Dock icon.

    Hush is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Hush.app"
  EOS
end
