cask "cubby" do
  version "0.1.1"
  sha256 "c4d52611549f2152739bfcfb2f470887df042828a9cdfd142d18d56ddbbe9695"

  url "https://github.com/Dharma-09/studionine/releases/download/cubby-v#{version}/Cubby-#{version}.dmg"
  name "Cubby"
  desc "See what fills your disk and get room back safely; removed files go to the Trash first"
  homepage "https://studionine.pages.dev/app.html?id=cubby"

  # Each version's installer is a release of this tap, tagged cubby-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^cubby-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "Cubby.app"

  uninstall quit: "app.cubby.Cubby"

  zap trash: [
    "~/Library/Application Support/Cubby",
    "~/Library/Caches/app.cubby.Cubby",
    "~/Library/Preferences/app.cubby.Cubby.plist",
  ]

  caveats <<~EOS
    Cubby is free for one day, then US$2.99 once (or part of studio nine, US$9.99).

    Cubby is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Cubby.app"
  EOS
end
