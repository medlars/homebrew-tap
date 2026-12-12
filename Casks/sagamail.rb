cask "sagamail" do
  version "3.2.0"
  sha256 "4c3697b2d2514b587380fa1cc5a66bf1fc6e3bfeb0861d8b910540daa9e651e2"

  url "https://sagamail.app/releases/SagaMail-#{version}.dmg"
  name "SagaMail"
  desc "Local-first macOS email client with 40-tool MCP server and PHIPA security locks"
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
