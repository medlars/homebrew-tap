cask "panomac" do
  version "0.2.0"
  sha256 "9d2fb39acc40bd6b874230834efafc08ff201bc5bcb288af35a81527986ce7ba"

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
