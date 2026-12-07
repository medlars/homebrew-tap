cask "launchgate" do
  version "0.4.78"
  sha256 "0094b009421f33ba3959b403dcb0035a67512d3558cde7789527b484cfd1bc38"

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
