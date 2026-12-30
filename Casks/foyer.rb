cask "foyer" do
  version "0.4.0"
  sha256 "db5cdde8287e2830195e8cac91d838996b5d6f999f4298d05d3373bbaaaeb9e6"

  url "https://github.com/getstudionine/studionine/releases/download/foyer-v#{version}/Foyer-#{version}.dmg"
  name "Foyer"
  desc "Sorts, finds and clears the files in your Downloads folder"
  homepage "https://getstudionine.com/foyer"

  # Each version's installer is a release of this tap, tagged foyer-v<version>.
  livecheck do
    url "https://github.com/getstudionine/studionine"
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
