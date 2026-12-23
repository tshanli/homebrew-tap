class YovoiceCli < Formula
  desc "Generate speech and music, transcribe audio and separate tracks locally"
  homepage "https://github.com/leemysw/yovoice"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/leemysw/yovoice/releases/download/v#{version}/yovoice-v#{version}-cli-macos-arm64.zip"
    sha256 "00568f473f0c3160260f1b27871272026e68df78e28b0ce996629b0a23a16fd0"

    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    url "https://github.com/leemysw/yovoice/releases/download/v#{version}/yovoice-v#{version}-cli-linux-x64.zip"
    sha256 "7862e59d689f3e4ec65c7454ea7e164b053b238e02c221f04ad3f71a01fccf66"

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
