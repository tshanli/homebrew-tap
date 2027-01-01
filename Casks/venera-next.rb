cask "venera-next" do
  version "1.22.0+261"
  sha256 "2f24bd9d70e7c5c7df5a94168b4661bb365b892784ba8b942eaa5c6feb6380fa"

  url "https://github.com/CyrilPeng/Venera-Next/releases/download/v1.22.0/VeneraNext-1.22.0%2B261.dmg"
  name "VeneraNext"
  desc "Comic reader for local files, WebDAV and third-party sources"
  homepage "https://github.com/CyrilPeng/Venera-Next"

  livecheck do
    url :url
    regex(/^VeneraNext[._-]v?(\d+(?:\.\d+)+\+\d+)\.dmg$/i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map { |asset| asset["name"]&.[](regex, 1) }
    end
  end

  depends_on macos: :monterey

  app "VeneraNext.app"

  zap trash: [
    "~/Library/Application Scripts/com.github.cyrilpeng.veneranext",
    "~/Library/Containers/com.github.cyrilpeng.veneranext",
  ]

  caveats do
    <<~EOS
      VeneraNext may need to be allowed in System Settings → Privacy & Security.

      If you see "VeneraNext is damaged and can't be opened" when launching the app,
      remove the quarantine attribute that macOS puts on unsigned applications:

        xattr -dr com.apple.quarantine /Applications/VeneraNext.app
    EOS
  end
end
