cask "plume" do
  version "0.7.0"
  sha256 "2032485e7454507461836c851b49027d9b302bb8d5c0b480c8f5bafd14a5eb4d"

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

    Plume is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Plume.app"
  EOS
end
