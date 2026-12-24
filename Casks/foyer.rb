cask "foyer" do
  version "0.1.0"
  sha256 "c329dbf91c9ad749dbce8ad62df19271e70a289bd9ef009bb3b3af9958620ea1"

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

  depends_on macos: :sonoma

  app "Foyer.app"

  uninstall quit: "com.studionine.files"

  zap trash: [
    "~/Library/Application Support/com.studionine.files",
    "~/Library/Caches/com.studionine.files",
    "~/Library/Preferences/com.studionine.files.plist",
  ]

  caveats <<~EOS
    Foyer is free for 7 days, then US$2.99 once (or part of studio nine, US$9.99).
    macOS asks once to let Foyer use your Downloads folder.
  EOS
end
