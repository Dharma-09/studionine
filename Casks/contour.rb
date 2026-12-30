cask "contour" do
  version "0.3.2"
  sha256 "e3bdbb3d1b28d9e85e6a29662bd389af041a6968045352b91de4a7090c6f84d6"

  url "https://github.com/getstudionine/studionine/releases/download/contour-v#{version}/Contour-#{version}.dmg"
  name "Contour"
  desc "Trackpad edges and corners as controls, with different edges per app"
  homepage "https://getstudionine.com/app.html?id=contour"

  # Each version's installer is a release of this tap, tagged contour-v<version>.
  livecheck do
    url "https://github.com/getstudionine/studionine"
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
