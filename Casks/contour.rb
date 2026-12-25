cask "contour" do
  version "0.3.0"
  sha256 "65f5f961793fcc06417ea0e81d229e6812186910a28de37c19a86f5b7b3f2260"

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
  EOS
end
