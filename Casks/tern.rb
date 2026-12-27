cask "tern" do
  version "1.0.5"

  on_arm do
    sha256 "af6bd9c4e22e52fb5ab62903578e4a916f47fec365586221b41ed2e373611523"

    url "https://build.stencil.so/d/tern/20261227-063741-84aa050/Tern-1.0.5-macos-arm64.zip"
  end
  on_intel do
    sha256 "f42bd002854fb6ec25d19ed7c058214f015b2f5098fd39b20ff240cc86a47824"

    url "https://build.stencil.so/d/tern/20261227-063741-84aa050/Tern-1.0.5-macos-x86_64.zip"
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
