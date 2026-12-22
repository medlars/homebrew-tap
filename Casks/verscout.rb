cask "verscout" do
  version "3.0.0.18"
  sha256 "59808cf87ab81a30efb729d66466e5cd5d90913a2a500dc805fd3ee91ec2221a"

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
