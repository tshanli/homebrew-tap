cask "yovoice" do
  version "1.1.0"
  sha256 "ca809e2781286a297e8c2f1086178e73832327a7a36c23de310c2c0f1ffcda27"

  url "https://github.com/leemysw/yovoice/releases/download/v#{version}/yovoice-v#{version}-macos-arm64.dmg"
  name "yovoice"
  desc "Local-first audio and music creation studio"
  homepage "https://github.com/leemysw/yovoice"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "yovoice.app"
end
