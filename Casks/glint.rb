cask "glint" do
  version "0.7.3"
  sha256 "a01259c659e06b62fbea59926e692aae14dba9933b55261188b242a63c3b7b5f"

  url "https://github.com/Dharma-09/studionine/releases/download/glint-v#{version}/Glint-#{version}.dmg"
  name "Glint"
  desc "Screen capture: areas, windows, scrolling pages, timer, OCR and recording"
  homepage "https://getstudionine.com/app.html?id=glint"

  # Each version's installer is a release of this tap, tagged glint-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^glint-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Glint.app"

  uninstall quit: "com.studionine.glint"

  zap trash: [
    "~/Library/Application Support/Glint",
    "~/Library/Caches/com.studionine.glint",
    "~/Library/Preferences/com.studionine.glint.plist",
  ]

  caveats <<~EOS
    Glint is free for 7 days, then US$2.99 once (or part of studio nine:
    US$9.99 until 7 January 2027, then US$19.99).
    It lives in the menu bar. Press ⌘⇧2 for the capture bar.
    macOS asks for Screen Recording permission the first time you capture.
  EOS
end
