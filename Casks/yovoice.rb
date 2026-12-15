cask "yovoice" do
  version "0.10.0"
  sha256 "0309afc3a7214311a9954e03ddb06969bd214109f74a7d8ffb9b03e2e2d12364"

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
