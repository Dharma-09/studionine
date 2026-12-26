cask "cubby" do
  version "0.6.2"
  sha256 "e70cbd2473756570bb6627e1ce980325f5cf3537696a1a3f4a226ba7521732b5"

  url "https://github.com/Dharma-09/studionine/releases/download/cubby-v#{version}/Cubby-#{version}.dmg"
  name "Cubby"
  desc "See what fills your disk and free space safely, via the Trash first"
  homepage "https://getstudionine.com/app.html?id=cubby"

  # Each version's installer is a release of this tap, tagged cubby-v<version>.
  livecheck do
    url "https://github.com/Dharma-09/studionine"
    regex(/^cubby-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Cubby.app"

  uninstall quit: "app.cubby.Cubby"

  zap trash: [
    "~/Library/Application Support/Cubby",
    "~/Library/Caches/app.cubby.Cubby",
    "~/Library/Preferences/app.cubby.Cubby.plist",
  ]

  caveats <<~EOS
    Cubby is free for 7 days, then US$2.99 once (or part of studio nine, US$9.99).
  EOS
end
