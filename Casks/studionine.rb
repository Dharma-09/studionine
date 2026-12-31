cask "studionine" do
  version "1.5.1"
  sha256 "6de584f02d114006f6a32f68a57a4ae8d2c9b02e4f5c3664b5807f36cbce105c"

  url "https://github.com/getstudionine/studionine/releases/download/studionine-v#{version}/StudioNine-#{version}.dmg"
  name "studio nine"
  desc "Launcher that installs, updates and unlocks the studio nine apps"
  homepage "https://getstudionine.com/"

  # Each version's installer is a release of this tap, tagged studionine-v<version>.
  livecheck do
    url "https://github.com/getstudionine/studionine"
    regex(/^studionine-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "StudioNine.app"

  uninstall quit: "com.studionine.launcher"

  zap trash: [
    "~/Library/Application Support/StudioNine",
    "~/Library/Caches/com.studionine.launcher",
    "~/Library/Preferences/com.studionine.launcher.plist",
  ]

  caveats <<~EOS
    The launcher is free. Every app is free for 7 days, then one licence key
    unlocks them: US$9.99 for all apps until 7 January 2027 (then
    US$19.99), or US$2.99 for one.
  EOS
end
