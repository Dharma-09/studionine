cask "studionine" do
  version "1.1.1"
  sha256 "88ea9e5bcd2d14311f5f7a4094dffdd3ae870143c81428ea2b60d9f031d583a8"

  url "https://github.com/Dharma-09/studionine/releases/download/studionine-v#{version}/StudioNine-#{version}.dmg"
  name "studio nine"
  desc "Launcher for the studio nine Mac apps: install, update and unlock them in one place"
  homepage "https://studionine.pages.dev/"

  # Each version's installer is a release of this tap, tagged studionine-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^studionine-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "StudioNine.app"

  uninstall quit: "com.studionine.launcher"

  zap trash: [
    "~/Library/Application Support/StudioNine",
    "~/Library/Caches/com.studionine.launcher",
    "~/Library/Preferences/com.studionine.launcher.plist",
  ]

  caveats <<~EOS
    The launcher is free. Every app is free for one day, then one licence key
    unlocks them: US$9.99 for all apps, or US$2.99 for one.

    studio nine is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/StudioNine.app"
  EOS
end
