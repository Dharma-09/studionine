cask "contour" do
  version "0.2.2"
  sha256 "109e5c90203dece989e9230fc6dbd2c417dd44eec91cd812095a75d7d62f1fd2"

  url "https://github.com/Dharma-09/studionine/releases/download/contour-v#{version}/Contour-#{version}.dmg"
  name "Contour"
  desc "Trackpad edges and corners as controls, with different edges per app"
  homepage "https://getstudionine.com/app.html?id=contour"

  # Each version's installer is a release of this tap, tagged contour-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^contour-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :ventura

  app "Contour.app"

  uninstall quit: "com.studionine.contour"

  zap trash: "~/Library/Preferences/com.studionine.contour.plist"

  caveats <<~EOS
    Contour is free to use and open source.
    More Mac apps from studio nine: https://getstudionine.com
    It needs Accessibility access: System Settings > Privacy & Security > Accessibility.

    Contour is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Contour.app"
  EOS
end
