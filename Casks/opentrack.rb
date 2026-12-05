cask "opentrack" do
  version "6.0.2"
  sha256 "6a0030d7c1c9b5458cbabbc01eccdb15021e6a0d14a65e1941e1a6e47a68b518"

  url "https://github.com/bircni/aitrack/releases/download/v#{version}/opentrack_#{version}_aarch64.dmg"
  name "opentrack"
  desc "Menu bar app tracking Claude Code and Codex usage limits and cost"
  homepage "https://github.com/bircni/aitrack"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "opentrack.app"

  caveats do
    <<~EOS
      opentrack is ad-hoc signed and not notarized by Apple, so macOS may block it
      on first launch. Allow it in System Settings → Privacy & Security → Open Anyway,
      or remove the quarantine attribute:

        xattr -dr com.apple.quarantine /Applications/opentrack.app
    EOS
  end

  zap trash: [
    "~/Library/Application Support/dev.bircni.opentrack",
    "~/Library/Caches/dev.bircni.opentrack",
    "~/Library/Preferences/dev.bircni.opentrack.plist",
    "~/Library/Saved Application State/dev.bircni.opentrack.savedState",
    "~/Library/WebKit/dev.bircni.opentrack",
  ]
end
