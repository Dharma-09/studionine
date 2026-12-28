cask "contour" do
  version "0.3.1"
  sha256 "76ee0f1ae2bc127bdf99d8a87f356f19bb98aee68f9610f9819f4c33486ced3a"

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

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Contour.app"

  uninstall quit: "com.studionine.contour"

  zap trash: "~/Library/Preferences/com.studionine.contour.plist"

  caveats <<~EOS
    Contour is free to use and open source.
    More Mac apps from studio nine: https://getstudionine.com
    It needs Accessibility access: System Settings > Privacy & Security > Accessibility.
  EOS
end
