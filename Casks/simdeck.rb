# Filled with the version and the tarball's SHA-256 by the release workflow, pushed to
# kondaurovDev/homebrew-tap as Casks/simdeck.rb. The binary is signed and notarized:
# the quarantine a cask sets lets it run.
cask "simdeck" do
  version "0.6.0"
  sha256 "a5a0f901f1b461fbb13cbd2f13f3a164bfb4b2242e65855487a5c02843299a8a"

  url "https://github.com/kondaurovDev/simdeck/releases/download/v#{version}/simdeck-#{version}-macos-arm64.tar.gz"
  name "simdeck"
  desc "Command-line driver for iOS simulator apps and web pages"
  homepage "https://github.com/kondaurovDev/simdeck"

  livecheck do
    skip "Written by simdeck's release workflow"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "simdeck"
end
