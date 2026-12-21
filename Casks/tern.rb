cask "tern" do
  version "1.0.1"

  on_arm do
    sha256 "ce92d920a8ad2b68d91c1faa231eeb805fcf8d3c50da1dfa2988269df9cca463"

    url "https://build.stencil.so/d/tern/20261220-234644-5803524/Tern-1.0.1-macos-arm64.zip"
  end
  on_intel do
    sha256 "4ce8a9cb10565068e0cf0f9c6cb4b167768e03d3f3e84f6bd0e37c908219aace"

    url "https://build.stencil.so/d/tern/20261220-234644-5803524/Tern-1.0.1-macos-x86_64.zip"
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
