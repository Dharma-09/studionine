cask "contour" do
  version "0.1.0"
  sha256 "780e28d0cd2359e3aafec09b1476a9345c8d7a8a097e616b193f2fb70c9f3584"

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
    Contour is free and open source.
    It needs Accessibility access: System Settings > Privacy & Security > Accessibility.

    Contour is not notarised by Apple yet, so macOS may block it the first time.
    Open it once, then go to System Settings > Privacy & Security and click
    Open Anyway. Or, in Terminal:
      xattr -dr com.apple.quarantine "/Applications/Contour.app"
  EOS
end
