cask "hush" do
  version "0.11.0"
  sha256 "3276cf4f6985b5f9c80861a328dd486533e01cd1b430dd72f793e2a6fa11d30d"

  url "https://github.com/getstudionine/studionine/releases/download/hush-v#{version}/Hush-#{version}.dmg"
  name "Hush"
  desc "Hide the menu bar icons you don't need and bring them back with a click"
  homepage "https://getstudionine.com/app.html?id=hush"

  # Each version's installer is a release of this tap, tagged hush-v<version>.
  livecheck do
    url "https://github.com/getstudionine/studionine"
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
