cask "cubby" do
  version "0.7.0"
  sha256 "9b4ab870f99cba65ab995a81d6219cb1240a996bedca9d89a9904c20df00969b"

  url "https://github.com/getstudionine/studionine/releases/download/cubby-v#{version}/Cubby-#{version}.dmg"
  name "Cubby"
  desc "See what fills your disk and free space safely, via the Trash first"
  homepage "https://getstudionine.com/app.html?id=cubby"

  # Each version's installer is a release of this tap, tagged cubby-v<version>.
  livecheck do
    url "https://github.com/getstudionine/studionine"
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
    Cubby is free for 7 days, then US$2.99 once (or part of studio nine:
    US$9.99 until 7 January 2027, then US$19.99).
  EOS
end
