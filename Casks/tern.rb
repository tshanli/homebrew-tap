cask "tern" do
  version "1.0.4"

  on_arm do
    sha256 "b3df86e8678644b778616c81df1f5e759b4102a10275d721f3b8075552ef63bf"

    url "https://build.stencil.so/d/tern/20261224-172401-9f6b5a5/Tern-1.0.4-macos-arm64.zip"
  end
  on_intel do
    sha256 "85bbbe365a75975bef1c0307f927c4d30dcf21a623f1c90b3fac381e2f09405d"

    url "https://build.stencil.so/d/tern/20261224-172401-9f6b5a5/Tern-1.0.4-macos-x86_64.zip"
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
