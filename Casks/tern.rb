cask "tern" do
  version "1.0.2"

  on_arm do
    sha256 "3c23146776f12acce270fb23cbd5682db79f8d02a2c047b0426b73d581b793d5"

    url "https://build.stencil.so/d/tern/20261222-113618-2d7f515/Tern-1.0.2-macos-arm64.zip"
  end
  on_intel do
    sha256 "50a7ce7b1da23d7e90dd8d5f286d5283b89b55fd3689eded0d55b27b7333074a"

    url "https://build.stencil.so/d/tern/20261222-113618-2d7f515/Tern-1.0.2-macos-x86_64.zip"
  end

  name "Tern"
  desc "Terminal emulator with coding agent integration"
  homepage "https://build.stencil.so/tern"

  livecheck do
    url "https://build.stencil.so/api/products/tern/builds"
    strategy :json do |json|
      json["builds"].select { |build| build["channel"] == "stable" }.map { |build| build["version"] }
    end
  end

  depends_on macos: :ventura

  app "Tern.app"
end
