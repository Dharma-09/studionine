cask "plume" do
  version "0.9.4"
  sha256 "a7e793d9b779f643ad83ce5ba76828c2d86b7c4de5f93d06d82cf5542cf24558"

  url "https://github.com/Dharma-09/studionine/releases/download/plume-v#{version}/Plume-#{version}.dmg"
  name "Plume"
  desc "Menu bar calendar: type events in plain words, week view and a morning briefing"
  homepage "https://getstudionine.com/app.html?id=plume"

  # Each version's installer is a release of this tap, tagged plume-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^plume-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Plume.app"

  uninstall quit: "com.studionine.plume"

  zap trash: [
    "~/Library/Application Support/Plume",
    "~/Library/Caches/com.studionine.plume",
    "~/Library/Preferences/com.studionine.plume.plist",
  ]

  caveats <<~EOS
    Plume is free for 7 days, then US$2.99 once (or part of studio nine, US$9.99).
    It lives in the menu bar. Click the calendar icon to see your week.
    macOS asks for Calendars access the first time you open it.
  EOS
end
