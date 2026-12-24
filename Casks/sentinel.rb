cask "sentinel" do
  version "0.1.1"
  sha256 "b911277e13a56a732a9bd35de4fd6afc5dd5b384d2e3220b50c4fee727438b8c"

  url "https://downloads.vohux.com/sentinel/Sentinel-#{version}.dmg"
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
