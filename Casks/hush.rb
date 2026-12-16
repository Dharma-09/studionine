cask "hush" do
  version "0.4.1"
  sha256 "bbe76a9d84b074c87c94b31db93a04750050a660c678e8e4aecc5f6e4b4f16bc"

  url "https://github.com/Dharma-09/studionine/releases/download/hush-v#{version}/Hush-#{version}.dmg"
  name "Hush"
  desc "Quiet the menu bar: hide the icons you don't need and bring them back with a click"
  homepage "https://getstudionine.com/app.html?id=hush"

  # Each version's installer is a release of this tap, tagged hush-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^hush-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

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
