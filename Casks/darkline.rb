cask "darkline" do
  version "1.5.6"
  sha256 "493825be2dbcd750dcb9a93ca64403d756298ba2974b0700788c92b0edaa351e"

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
