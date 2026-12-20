cask "neriplayer" do
  version "26.12.27364"

  on_arm do
    sha256 "08457cb78666b345157d5a8ec46c281b3b9619df86b0f48735a6563ab91fdc9d"

    url "https://github.com/cwuom/NeriPlayer-Desktop/releases/download/NeriPlayer-#{version}/NeriPlayer_#{version}_aarch64-adhoc.dmg"
  end
  on_intel do
    sha256 "1311d5c0beabcca6d336134d85a70dd6099271de8fdaf8883c96d9026583b84f"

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
