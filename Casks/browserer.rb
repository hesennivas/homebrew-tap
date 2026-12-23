cask "browserer" do
  version "0.0.1-20261223211849"
  sha256 "2c234d77d035d05e0fec0d3dc581dcfad3b21833065e96959e00757a125a0d98"

  url "https://github.com/hesennivas/browserer/releases/download/v#{version}/Browserer-#{version}.dmg"
  name "browserer"
  desc "Browser picker and link router"
  homepage "https://github.com/hesennivas/browserer"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Browserer.app"

  zap trash: [
    "~/.config/browserer",
    "~/Library/Caches/com.hesennivas.browserer",
    "~/Library/Caches/com.hesennivas.browserer.settings",
    "~/Library/HTTPStorages/com.hesennivas.browserer",
    "~/Library/Preferences/com.hesennivas.browserer.plist",
    "~/Library/Preferences/com.hesennivas.browserer.settings.plist",
  ]
end
