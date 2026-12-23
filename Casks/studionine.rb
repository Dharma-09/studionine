cask "studionine" do
  version "1.4.18"
  sha256 "3596cf457463755d09e9f676d4e12c8cf626735c90305abeec18bb8d4261429c"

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
