class Borders < Formula
  desc "Window border system for macOS (tshanli fork with yabai float/scratchpad colors)"
  homepage "https://github.com/tshanli/JankyBorders"
  version "1.9.0-1"
  url "https://github.com/tshanli/JankyBorders/archive/refs/tags/v#{version}.tar.gz"
  sha256 "29ba8c77ec374cc0fb83f81f074cdeb5550ff5271349ada14767aa4ade712eb7"
  license "GPL-3.0-only"
  head "https://github.com/tshanli/JankyBorders.git", branch: "main"

  depends_on :macos

  # Same as upstream's formula: the makefile links the private SkyLight framework,
  # which Homebrew's superenv compiler shims get in the way of.
  env :std

  def install
    ENV.delete("CFLAGS")
    ENV.delete("LDFLAGS")
    ENV.delete("CXXFLAGS")
    system "make"

    system "codesign", "--force", "-s", "-", "bin/borders"
    bin.install "bin/borders"
    man1.install "docs/borders.1"
    (var/"log/borders").mkpath
  end

  service do
    run opt_bin/"borders"
    environment_variables PATH: std_service_path_env, LANG: "en_US.UTF-8"
    keep_alive true
    process_type :interactive
    log_path var/"log/borders/borders.out.log"
    error_log_path var/"log/borders/borders.err.log"
  end

  test do
    assert_match "borders-v", shell_output("#{bin}/borders --version")
  end
end
