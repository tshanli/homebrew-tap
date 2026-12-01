cask "supersonic" do
  version "0.22.1"

  on_arm do
    sha256 "54c6bc05216f428a34fffeb739c982cae9d23ff423c8826e381a2ee6fde6d78a"

    url "https://github.com/supersonic-app/supersonic/releases/download/v#{version}/Supersonic-#{version}-mac-arm64.zip"
  end
  on_intel do
    sha256 "983be4516e140b0691e47063f803c2e0b01eb886334480548c06a5fb694fc875"

    url "https://github.com/supersonic-app/supersonic/releases/download/v#{version}/Supersonic-#{version}-mac-x64.zip"
  end

  name "Supersonic"
  desc "Desktop client for self-hosted music servers"
  homepage "https://github.com/supersonic-app/supersonic"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on :macos

  app "Supersonic.app"

  zap trash: [
    "~/Library/Application Support/supersonic",
    "~/Library/Caches/supersonic",
    "~/Library/Saved Application State/io.github.supersonic-app.supersonic.savedState",
  ]

  caveats do
    <<~EOS
      Supersonic is ad-hoc signed and not notarized by Apple, so macOS may block it
      on first launch. Allow it in System Settings → Privacy & Security → Open Anyway,
      or remove the quarantine attribute (again after each upgrade):

        xattr -dr com.apple.quarantine /Applications/Supersonic.app
    EOS
  end
end
