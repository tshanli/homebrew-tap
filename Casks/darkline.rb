cask "darkline" do
  version "1.9.11"
  sha256 "e8976ff10053b885d2a6bd3526e32b29f23df927aaca0401dc8ab8e0184478ac"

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
