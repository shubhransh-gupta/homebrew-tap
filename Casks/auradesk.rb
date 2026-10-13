cask "auradesk" do
  version "1.2.0"
  sha256 "6d08a7bfe9a26ecffaa4ab761e87aae7fc451e79cdac27e250ee6d57f3832287"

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
