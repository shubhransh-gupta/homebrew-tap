cask "shubhransh-proxy" do
  version "3.0.2"
  sha256 "d5f9068b5ad1d9d2436b7ba739e3f5da8132a8adb30d47050bfe0d78ab045b86"

  url "https://github.com/shubhransh-gupta/ShubhranshProxy/releases/download/v#{version}/ShubhranshProxy-#{version}.dmg"
  name "ShubhranshProxy"
  desc "Native macOS HTTP(S) debugging proxy & Charles/Proxyman alternative"
  homepage "https://shubhransh-gupta.github.io/ShubhranshProxy/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "ShubhranshProxy.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/ShubhranshProxy.app"],
                   sudo: false
  end

  uninstall quit: "com.lk.ShubhranshProxy"

  zap trash: [
    "~/Library/Application Support/ShubhranshProxy",
    "~/Library/Caches/com.lk.ShubhranshProxy",
    "~/Library/Preferences/com.lk.ShubhranshProxy.plist",
  ]
end
