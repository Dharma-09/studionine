cask "studionine" do
  version "1.4.22"
  sha256 "3c68560e02c09d1774ef91266275f9ddd9aedba9c8365536b1f4ec0030804ba0"

  url "https://github.com/Dharma-09/studionine/releases/download/studionine-v#{version}/StudioNine-#{version}.dmg"
  name "studio nine"
  desc "Launcher that installs, updates and unlocks the studio nine apps"
  homepage "https://getstudionine.com/"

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
    The launcher is free. Every app is free for 7 days, then one licence key
    unlocks them: US$9.99 for all apps, or US$2.99 for one.
  EOS
end
