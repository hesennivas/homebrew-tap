cask "browserer" do
  version "0.0.1-20261220165833"
  sha256 "441bdec5b89205550edf8a44a755d20bffc96e10e17525d8246a7d6a66d2230d"

  url "https://github.com/hesennivas/browserer/releases/download/v#{version}/Browserer-#{version}.dmg"
  name "browserer"
  desc "Browser picker and link router"
  homepage "https://github.com/hesennivas/browserer"

  auto_updates false
  depends_on macos: ">= :sonoma"

  app "Browserer.app"

  zap trash: [
    "~/.config/browserer",
    "~/Library/Caches/com.hesennivas.browserer",
    "~/Library/Caches/com.hesennivas.browserer.settings",
    "~/Library/Preferences/com.hesennivas.browserer.plist",
    "~/Library/Preferences/com.hesennivas.browserer.settings.plist",
  ]
end
