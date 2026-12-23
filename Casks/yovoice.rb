cask "yovoice" do
  version "1.0.0"
  sha256 "d48a8c65f86498fc1923b665a59b317b2ebe2d276758d16825f45e416fc5ef66"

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
