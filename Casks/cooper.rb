cask "cooper" do
  version "0.4.0"
  sha256 "ef05d2da171f9e019c33912549bb065faee10ce6852159eda6f79fd8734049c5"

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
  EOS
end
