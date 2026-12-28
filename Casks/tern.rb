cask "tern" do
  version "1.0.6"

  on_arm do
    sha256 "80d427a65dc0b1ed3717a0f040043d5da18e40c4a926d5a2285198f06b7d2484"

    url "https://build.stencil.so/d/tern/20261228-030442-d6485d8/Tern-1.0.6-macos-arm64.zip"
  end
  on_intel do
    sha256 "c8b14ee4280fa5a84a84438bbf8148f091a5a1730ffcc76f268f92615dc662ca"

    url "https://build.stencil.so/d/tern/20261228-030442-d6485d8/Tern-1.0.6-macos-x86_64.zip"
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
