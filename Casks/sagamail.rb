cask "sagamail" do
  version "3.0.4"
  sha256 "59480ab19e52fe820ea94f027bf705ef89b7c7394ee7791310747c23340879fe"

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
