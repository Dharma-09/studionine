cask "hush" do
  version "0.7.0"
  sha256 "e1057e24030fbe51d7237f7a8ec5f595953522ebb636f1655a882a2bd29c40bc"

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
