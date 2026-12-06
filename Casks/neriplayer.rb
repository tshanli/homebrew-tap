cask "neriplayer" do
  version "26.12.7121"

  on_arm do
    sha256 "a9c1b17781d724475b6dcd87c7b39a913470f8f37497ea55e76fd96e9cfa5df2"

    url "https://github.com/cwuom/NeriPlayer-Desktop/releases/download/NeriPlayer-#{version}/NeriPlayer_#{version}_aarch64-adhoc.dmg"
  end
  on_intel do
    sha256 "4cd2ff238e5e33066afc43812dfe1e02b1f7693d5b79f71f6606b8d69b4c8192"

    url "https://github.com/cwuom/NeriPlayer-Desktop/releases/download/NeriPlayer-#{version}/NeriPlayer_#{version}_x64-adhoc.dmg"
  end

  name "NeriPlayer"
  desc "Multi-source streaming, local music management and word-synced lyrics player"
  homepage "https://github.com/cwuom/NeriPlayer-Desktop"

  livecheck do
    url :url
    regex(/^NeriPlayer[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on macos: :big_sur

  app "NeriPlayer.app"

  caveats do
    <<~EOS
      NeriPlayer is ad-hoc signed and not notarized by Apple, so macOS may block it
      on first launch. Allow it in System Settings → Privacy & Security → Open Anyway,
      or remove the quarantine attribute:

        xattr -dr com.apple.quarantine /Applications/NeriPlayer.app
    EOS
  end

  zap trash: [
    "~/Library/Application Support/moe.ouom.neriplayer.desktop",
    "~/Library/Caches/moe.ouom.neriplayer.desktop",
    "~/Library/Preferences/moe.ouom.neriplayer.desktop.plist",
    "~/Library/Saved Application State/moe.ouom.neriplayer.desktop.savedState",
    "~/Library/WebKit/moe.ouom.neriplayer.desktop",
  ]
end
