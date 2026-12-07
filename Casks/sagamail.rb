cask "sagamail" do
  version "1.0.1"
  sha256 "e8c1f9af82f1b7068e2ec700ca2e39597bd7ea345f30c010a9e6ee83acab4777"

  url "https://sagamail.app/releases/SagaMail-#{version}.dmg"
  name "SagaMail"
  desc "Local-first macOS email client with 35-tool MCP server and PHIPA security locks"
  homepage "https://sagamail.app"

  livecheck do
    url "https://sagamail.app/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :sonoma

  app "SagaMail.app"

  zap trash: [
    "~/Library/Application Support/SagaMail",
    "~/Library/Application Support/com.sagamail.app",
    "~/Library/Caches/com.sagamail.app",
    "~/Library/Group Containers/group.com.sagamail",
    "~/Library/Preferences/com.sagamail.app.plist",
  ]
end
