# The template the release workflow fills (0.1.1, 78ba764a45c3ab7dba4f43aa4534953185697a02db6ccaf501a218bbd89d4080) into kondaurovDev/homebrew-tap.
class Simdeck < Formula
  desc "Drive the iOS simulator from the command line: tap, type, read the screen, Safari"
  homepage "https://github.com/kondaurovDev/simdeck"
  url "https://github.com/kondaurovDev/simdeck/releases/download/v0.1.1/simdeck-0.1.1-macos-arm64.tar.gz"
  sha256 "78ba764a45c3ab7dba4f43aa4534953185697a02db6ccaf501a218bbd89d4080"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "simdeck"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/simdeck --version")
  end
end
