cask "scripted" do
  version "1.0.0"

  on_arm do
    sha256 "1111111111111111111111111111111111111111111111111111111111111111"

    url "https://cdn.example.test/uploads/2026/01/02/Scripted_1.0.0_arm64_260102.dmg",
        verified: "cdn.example.test/"
  end
  on_intel do
    sha256 "2222222222222222222222222222222222222222222222222222222222222222"

    url "https://cdn.example.test/uploads/2026/01/02/Scripted_1.0.0_x64_260102.dmg",
        verified: "cdn.example.test/"
  end

  name "Scripted"
  desc "Fixture for a script-tracked cask whose URLs do not derive from its version"
  homepage "https://example.test/"

  app "Scripted.app"
end
