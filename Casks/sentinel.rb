cask "sentinel" do
  version "0.1.2"
  sha256 "ebf4aae52e6fc62782fb5e9496bc8e2685bdddd1762c346fb4620c346c51b8f4"

  url "https://releases.sentinelforclaude.com/Sentinel-#{version}.dmg"
  name "Sentinel"
  desc "Local AST guardrails, Multi-Agent Cockpit, and AI Pool for AI coding agents"
  homepage "https://sentinelforclaude.com"

  livecheck do
    url "https://downloads.vohux.com/sentinel/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "Sentinel.app"

  zap trash: [
    "~/Library/Application Support/Sentinel",
    "~/Library/Logs/Sentinel",
    "~/Library/Preferences/com.vohux.sentinel.plist",
  ]
end
