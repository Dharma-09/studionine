cask "hush" do
  version "0.10.3"
  sha256 "e132d8ef32ea4b2fcd82c337a721846d399770db2ff1f199cfe83a083bf60ac4"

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
  depends_on macos: :sonoma

  app "Hush.app"

  uninstall quit: "com.studionine.hush"

  zap trash: [
    "~/Library/Application Support/Hush",
    "~/Library/Caches/com.studionine.hush",
    "~/Library/Preferences/com.studionine.hush.plist",
  ]

  caveats <<~EOS
    Hush is free for 7 days, then US$2.99 once (or part of studio nine:
    US$9.99 until 7 January 2027, then US$19.99).
    It lives in the menu bar and has no Dock icon.
  EOS
end
