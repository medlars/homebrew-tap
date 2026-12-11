cask "coding-factory-app" do
  version "1.0.0"
  sha256 "4f033e9f63dcd943f6ec6058fc60f704bcf36fac60d54a24ecf9a108b6f021a5"

  url "https://downloads.vohux.com/coding-factory-app/CodingFactoryApp-#{version}.dmg"
  name "Coding Factory"
  desc "Multiplatform AI Software Factory IDE and 5-workspace governance studio"
  homepage "https://vohux.com/coding-factory-app"

  depends_on macos: :sonoma

  app "CodingFactoryApp.app"

  zap trash: [
    "~/Library/Application Support/com.vohux.codingfactory.app",
    "~/Library/Logs/com.vohux.codingfactory.app",
    "~/Library/Preferences/com.vohux.codingfactory.app.plist",
  ]
end
