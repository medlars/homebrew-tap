cask "coding-factory-app" do
  version "1.0.0"
  sha256 "a59a0dcf5005bc7a11e6742071b55bd3df5ad9f678ecad8af24d394575fa0db9"

  url "https://downloads.vohux.com/coding-factory-app/CodingFactoryApp-#{version}.dmg"
  name "Coding Factory"
  desc "Multiplatform AI Software Factory IDE and 5-workspace governance studio"
  homepage "https://vohux.com/coding-factory"

  depends_on macos: :sonoma

  app "CodingFactoryApp.app"

  zap trash: [
    "~/Library/Application Support/com.vohux.codingfactory.app",
    "~/Library/Logs/com.vohux.codingfactory.app",
    "~/Library/Preferences/com.vohux.codingfactory.app.plist",
  ]
end
