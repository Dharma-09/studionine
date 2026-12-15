cask "glint" do
  version "0.3.2"
  sha256 "056b66440c6002132c60aee0763b0f1fe4fdba2e9cc2efe6511a8af23a29cf91"

  url "https://github.com/Dharma-09/studionine/releases/download/glint-v#{version}/Glint-#{version}.dmg"
  name "Glint"
  desc "Screen capture: areas, windows, scrolling pages, timer, on-device OCR and recording"
  homepage "https://studionine.pages.dev/app.html?id=glint"

  # Each version's installer is a release of this tap, tagged glint-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^glint-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "Glint.app"

  uninstall quit: "com.studionine.glint"

  zap trash: [
    "~/Library/Application Support/Glint",
    "~/Library/Caches/com.studionine.glint",
    "~/Library/Preferences/com.studionine.glint.plist",
  ]

  caveats <<~EOS
    Glint is free for one day, then part of studio nine (US$9.99 for all apps).
    It lives in the menu bar. Press ⌘⇧2 for the capture bar.
    macOS asks for Screen Recording permission the first time you capture.

    Glint is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Glint.app"
  EOS
end
