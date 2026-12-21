cask "cooper" do
  version "0.2.6"
  sha256 "4c59e38aec0f9ede3bb927de212e53b9619225d0dd75208d0bc7c823f0b38a03"

  url "https://github.com/Dharma-09/studionine/releases/download/cooper-v#{version}/Cooper-#{version}.dmg"
  name "Cooper"
  desc "Glass dock replacement with groups, stacks and magnification"
  homepage "https://getstudionine.com/app.html?id=cooper"

  # Each version's installer is a release of this tap, tagged cooper-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^cooper-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "Cooper.app"

  uninstall quit: "com.studionine.cooper"

  zap trash: [
    "~/Library/Application Support/Cooper",
    "~/Library/Caches/com.studionine.cooper",
    "~/Library/Preferences/com.studionine.cooper.plist",
  ]

  caveats <<~EOS
    Cooper is free for 7 days, then US$2.99 once (or part of studio nine, US$9.99).
    Cooper hides the macOS Dock while it runs and puts it back when you quit.
    macOS asks for Accessibility permission, to minimize and restore windows.

    Cooper is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Cooper.app"
  EOS
end
