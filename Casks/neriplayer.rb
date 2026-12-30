cask "neriplayer" do
  version "26.12.41217"

  on_arm do
    sha256 "858c578050a3234ee2ca38211b460ab6bacfea05f62ce71ea39ecf46124a8c09"

    url "https://github.com/cwuom/NeriPlayer-Desktop/releases/download/NeriPlayer-#{version}/NeriPlayer_#{version}_aarch64-adhoc.dmg"
  end
  on_intel do
    sha256 "163686b86b1b3e26e24c51f932f14e4942b9c120cebf1a44fbdb3afbc8c16b68"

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
