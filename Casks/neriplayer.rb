cask "neriplayer" do
  version "26.12.21408"

  on_arm do
    sha256 "1489fcab2e39d2f08fedf5b3982a192963daf441a821ada9ebed27e5d3a320ac"

    url "https://github.com/cwuom/NeriPlayer-Desktop/releases/download/NeriPlayer-#{version}/NeriPlayer_#{version}_aarch64-adhoc.dmg"
  end
  on_intel do
    sha256 "fb58f79a35ac5c1c0e16c62708b9ad4d986474d682f425b6508d6a15d8c2ab51"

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
