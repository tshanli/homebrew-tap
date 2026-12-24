class YovoiceCli < Formula
  desc "Generate speech and music, transcribe audio and separate tracks locally"
  homepage "https://github.com/leemysw/yovoice"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/leemysw/yovoice/releases/download/v#{version}/yovoice-v#{version}-cli-macos-arm64.zip"
    sha256 "3d2f73450271f65e6d2ee2382a4958df460dc061d27d194d5e04f611fb5aa946"

    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    url "https://github.com/leemysw/yovoice/releases/download/v#{version}/yovoice-v#{version}-cli-linux-x64.zip"
    sha256 "ce4c141de0557e47945d3adec15ff489f3b41428853fc549d6b1d271c1383de0"

    depends_on arch: :x86_64
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"yovoice"
  end

  test do
    assert_equal version.to_s, JSON.parse(shell_output("#{bin}/yovoice --version")).fetch("version")
  end
end
