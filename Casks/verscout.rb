cask "verscout" do
  version "3.0.0.15"
  sha256 "772833c4b019c4755446ffabab2d856af7f8a1aaec3b1c7af15176afcdd733a5"

  url "https://downloads.vohux.com/verscout/Verscout-#{version}.dmg"
  name "Verscout"
  desc "macOS app update intelligence, Sparkle/Homebrew/App Store scanner, and rollback guardian"
  homepage "https://verscout.app"

  livecheck do
    url "https://downloads.vohux.com/verscout/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :ventura"

  app "Verscout.app"

  zap trash: [
    "~/Library/Application Support/Verscout",
    "~/Library/Logs/Verscout",
    "~/Library/Preferences/com.verscout.updater.plist",
  ]
end
