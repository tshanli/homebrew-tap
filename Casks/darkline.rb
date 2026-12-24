cask "darkline" do
  version "1.5.11"
  sha256 "a050661a0a7066a6d0621b98d9a8ad1e81aa8b8c473c5f609b78c5788a6195cc"

  url "https://github.com/anomalyco/darkline/releases/download/v#{version}/Darkline-#{version}-macos-universal.dmg"
  name "Darkline"
  desc "Native PDF reader and editor"
  homepage "https://anoma.ly/darkline"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Darkline.app"

  zap trash: [
    "~/Library/Application Support/anomaly.darkline",
    "~/Library/Caches/anomaly.darkline",
    "~/Library/Logs/anomaly.darkline",
  ]
end
