cask "tern" do
  version "1.0.7"

  on_arm do
    sha256 "9c3dcf78dfef11966ba911a5da497a0d08d09cfd91c7ee731f3b9bd8c1e5b9f9"

    url "https://build.stencil.so/d/tern/20261229-042324-e66a2e0/Tern-1.0.7-macos-arm64.zip"
  end
  on_intel do
    sha256 "3471cd0d203a586d2e6c264527d73348ecb5ccbcfeb7b95fe1e3317c753f9e60"

    url "https://build.stencil.so/d/tern/20261229-042324-e66a2e0/Tern-1.0.7-macos-x86_64.zip"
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
