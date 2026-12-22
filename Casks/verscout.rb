cask "verscout" do
  version "3.0.0.17"
  sha256 "7062b0373fa51f58cddb58b9d710b466d95c15bfab4dd17ec9d99856c9597fdc"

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
