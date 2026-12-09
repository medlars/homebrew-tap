cask "launchgate" do
  version "0.5.0"
  sha256 "659bb2626159f2a888e9fa797ffcde4aa7598a554c38e0e8242f8ba9238e590b"

  url "https://downloads.vohux.com/launchgate/LaunchGate-#{version}.dmg"
  name "LaunchGate"
  desc "Hold macOS Login Items until network reachability succeeds with staggered launch"
  homepage "https://launchgate.dev"

  livecheck do
    url "https://downloads.vohux.com/launchgate/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :ventura

  app "LaunchGate.app"

  zap trash: [
    "~/Library/Application Support/com.vohux.launchgate",
    "~/Library/Logs/com.vohux.launchgate",
    "~/Library/Preferences/com.vohux.launchgate.plist",
  ]
end
