cask "shubhransh-proxy" do
  version "3.10.0"
  sha256 "4205a05f675fb6b5a3b7b2b745bc41aa2b1ea2b5290ed70c9110138274888596"

  url "https://github.com/shubhransh-gupta/ShubhranshProxy/releases/download/v#{version}/ShubhranshProxy-#{version}.dmg"
  name "ShubhranshProxy"
  desc "Native macOS HTTP(S) debugging proxy & Charles/Proxyman alternative"
  homepage "https://shubhransh-proxy.vercel.app/"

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
