cask "opentrack" do
  version "6.1.1"
  sha256 "d4489ca7f3548aaf95576b53ce31e313dc8c2b0a705da5c0d7ed9c9f04700f10"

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
