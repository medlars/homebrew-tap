cask "kastdrive" do
  version "0.2.2"
  sha256 "178b30fcd4d7d6aa262fdc787973f7c039ab95c5f231e1547ce26db6b4856e85"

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
