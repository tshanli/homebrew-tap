cask "darkline" do
  version "1.9.15"
  sha256 "eba1ea89d81f0e39a403b3f075044318d4743556c14a1eed88903510388d11b3"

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
