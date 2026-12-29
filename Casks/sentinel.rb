cask "sentinel" do
  version "0.1.3"
  sha256 "cc29fbefc65931cc48874d5915e4b68f1429bab81ef09868e21bcedf9f6221cc"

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
