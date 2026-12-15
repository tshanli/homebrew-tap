class YovoiceCli < Formula
  desc "Generate speech and music, transcribe audio and separate tracks locally"
  homepage "https://github.com/leemysw/yovoice"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    url "https://github.com/leemysw/yovoice/releases/download/v#{version}/yovoice-v#{version}-cli-macos-arm64.zip"
    sha256 "c586308a2a55572a49b6cec4065da27136f29f54e8a2f5b334918fc37b561c0b"

    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    url "https://github.com/leemysw/yovoice/releases/download/v#{version}/yovoice-v#{version}-cli-linux-x64.zip"
    sha256 "d2b50023fafc8d83b3963ec713678da903f30cc61cb4a8cba36019c1c0b98610"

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
