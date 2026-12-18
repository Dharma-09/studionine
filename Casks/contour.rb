cask "contour" do
  version "0.1.1"
  sha256 "8b588786b210a1db6cba4ed8c46878b6e983c892572ba37c1f94f377d1d238fe"

  url "https://github.com/Dharma-09/contour/releases/download/v#{version}/Contour-#{version}.dmg"
  name "Contour"
  desc "Trackpad edges and corners as controls, with different edges per app"
  homepage "https://github.com/Dharma-09/contour"

  livecheck do
    url :url
    strategy :github_latest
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
