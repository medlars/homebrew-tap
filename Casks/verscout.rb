cask "verscout" do
  version "3.0.0.15"
  sha256 "96cb458a77c44d6983d4cb98cdff47db7de643ddbd4c0bf3783df9a541b85789"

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
