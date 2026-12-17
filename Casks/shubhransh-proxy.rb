cask "shubhransh-proxy" do
  version "3.13.0"
  sha256 "8697fc39ba53af42e008e96e156e6bb994f169d363912b9a622493d9ba9f8206"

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
