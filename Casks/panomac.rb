cask "panomac" do
  version "0.2.1"
  sha256 "99d1272abc6804e88592e000b42a296fba868b3961cd97b3cf97c3df71a5ef3c"

  url "https://downloads.vohux.com/panomac/PanoMac-#{version}.dmg"
  name "PanoMac"
  desc "Panoramic macOS TCC permission X-ray, stale-grant detector, and deep uninstaller"
  homepage "https://vohux.com/panomac"

  livecheck do
    url "https://downloads.vohux.com/panomac/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :sonoma

  app "PanoMac.app"

  zap trash: [
    "~/Library/Application Support/com.vohux.panomac",
    "~/Library/Caches/com.vohux.panomac",
    "~/Library/Preferences/com.vohux.panomac.plist",
  ]
end
