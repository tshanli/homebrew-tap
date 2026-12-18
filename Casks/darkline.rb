cask "darkline" do
  version "1.0.0"
  sha256 "5b411fc91e59f011fd4dec4820911865c01ab5709d253f902dd45064d88518db"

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
