cask "tern" do
  version "1.0.8"

  on_arm do
    sha256 "cfb3a6a52e51c96da9fabf8165a9c38686bcdb1359b27c0461db961c3096a74a"

    url "https://build.stencil.so/d/tern/20261231-034035-17a8e81/Tern-1.0.8-macos-arm64.zip"
  end
  on_intel do
    sha256 "55f7ca54ca5502e653807182a8d28044321d78bf86bd05c92315f7288f79bfea"

    url "https://build.stencil.so/d/tern/20261231-034035-17a8e81/Tern-1.0.8-macos-x86_64.zip"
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
