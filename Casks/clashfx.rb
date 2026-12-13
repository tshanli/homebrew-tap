cask "clashfx" do
  version "1.1.12"
  sha256 "f08eeea8639fe6e0cbfc36c0210626c7f49314128a87b944965972693804fe3d"

  url "https://github.com/Clash-FX/ClashFX/releases/download/#{version}/ClashFX.dmg"
  name "ClashFX"
  desc "Menu bar proxy client"
  homepage "https://github.com/Clash-FX/ClashFX"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "ClashFX.app"

  zap trash: [
    "~/Library/Caches/com.clashfx.app",
    "~/Library/Preferences/com.clashfx.app.plist",
    "~/Library/Saved Application State/com.clashfx.app.savedState",
  ]
end
