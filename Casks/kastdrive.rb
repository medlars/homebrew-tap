cask "kastdrive" do
  version "0.2.3"
  sha256 "ae7e1079cd1df5f74b45dff20136fef1c4cd2d085d9cb27087657301ef27b7f6"

  url "https://downloads.vohux.com/kastdrive/KastDrive-#{version}.dmg"
  name "KastDrive"
  desc "Mount SMB, SFTP, WebDAV, S3, and Tailscale NAS volumes as native macOS File Provider online-only drives"
  homepage "https://kastdrive.com"

  livecheck do
    url "https://downloads.vohux.com/kastdrive/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "KastDrive.app"

  zap trash: [
    "~/Library/Application Support/KastDrive",
    "~/Library/Logs/KastDrive",
    "~/Library/Preferences/com.vohux.kastdrive.plist",
  ]
end
