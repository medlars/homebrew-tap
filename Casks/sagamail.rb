cask "sagamail" do
  version "2.0.0"
  sha256 "2b7c942ca44bc3c329c4fa82a51ce16ce1a24e7eb0d676fd209be8a2df28dfcb"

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
