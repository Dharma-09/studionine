cask "foyer" do
  version "0.3.4"
  sha256 "3525577e1f46e9bbe8276e421c70005d811a05a1b8d85cbbb65dbc6e5e721a87"

  url "https://github.com/Dharma-09/studionine/releases/download/foyer-v#{version}/Foyer-#{version}.dmg"
  name "Foyer"
  desc "Sorts, finds and clears the files in your Downloads folder"
  homepage "https://getstudionine.com/foyer"

  # Each version's installer is a release of this tap, tagged foyer-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^foyer-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Foyer.app"

  uninstall quit: "com.studionine.files"

  zap trash: [
    "~/Library/Application Support/com.studionine.files",
    "~/Library/Caches/com.studionine.files",
    "~/Library/Preferences/com.studionine.files.plist",
  ]

  caveats <<~EOS
    Foyer is free for 7 days, then US$2.99 once (or part of studio nine:
    US$9.99 until 7 January 2027, then US$19.99).
    macOS asks once to let Foyer use your Downloads folder.
  EOS
end
