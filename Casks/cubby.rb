cask "cubby" do
  version "0.1.0"
  sha256 "75d8aac63f1b667f2e8fa72ebfacaf21390471359300de979638919f5a2bafc0"

  url "https://github.com/Dharma-09/homebrew-studionine/releases/download/cubby-v#{version}/Cubby-#{version}.dmg"
  name "Cubby"
  desc "See what fills your disk and get room back safely; removed files go to the Trash first"
  homepage "https://studionine.pages.dev/app.html?id=cubby"

  # Each version's installer is a release of this tap, tagged cubby-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/homebrew-studionine"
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
