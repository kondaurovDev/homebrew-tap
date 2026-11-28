# The template the release workflow fills (0.1.0, ac8d228da8d0f0d5c86a09256e99aabbc1bea3e9fe8f0b1f93aecf8598bf0786) into kondaurovDev/homebrew-tap.
class Simdeck < Formula
  desc "Drive the iOS simulator from the command line: tap, type, read the screen, Safari"
  homepage "https://github.com/kondaurovDev/simdeck"
  url "https://github.com/kondaurovDev/simdeck/releases/download/v0.1.0/simdeck-0.1.0-macos-arm64.tar.gz"
  sha256 "ac8d228da8d0f0d5c86a09256e99aabbc1bea3e9fe8f0b1f93aecf8598bf0786"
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
