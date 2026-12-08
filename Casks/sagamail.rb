cask "sagamail" do
  version "2.0.2"
  sha256 "429a6839d52c90033d319f48b47b16ace507fda914ae5fe2428111acce81d2fb"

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
