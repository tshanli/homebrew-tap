cask "tern" do
  version "1.0.3"

  on_arm do
    sha256 "7beb34493531825ff0dc9ac22446bf8112b3f10e4acb3cb3fe09b233d989be4b"

    url "https://build.stencil.so/d/tern/20261223-151650-8055aad/Tern-1.0.3-macos-arm64.zip"
  end
  on_intel do
    sha256 "93965ff80034b948fd2b77ddbbddf82065e8f998500d5bdb80fc4dcbb3306ae0"

    url "https://build.stencil.so/d/tern/20261223-151650-8055aad/Tern-1.0.3-macos-x86_64.zip"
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
