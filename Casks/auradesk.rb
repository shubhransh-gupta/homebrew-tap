cask "auradesk" do
  version "1.2.0"
  sha256 "47811650e9c39ea68234517211c24c394dcf265724b2955127695120280db202"

  url "https://github.com/shubhransh-gupta/AuraDesk/releases/download/v#{version}/AuraDesk-macOS.zip"
  name "AuraDesk Pro"
  desc "4K live motion desktop, screen saver & lock screen engine for macOS"
  homepage "https://shubhransh-gupta.github.io/AuraDesk/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "AuraDesk.app"

  uninstall quit: "com.opensource.auradesk"

  zap trash: [
    "~/Library/Application Support/AuraDesk",
    "~/Library/Caches/com.opensource.auradesk",
    "~/Library/Preferences/com.opensource.auradesk.plist",
  ]
end
