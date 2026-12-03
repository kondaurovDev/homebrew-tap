# Filled with the version and the tarball's SHA-256 by the release workflow, pushed to
# kondaurovDev/homebrew-tap as Casks/simdeck.rb. The binary is signed and notarized:
# the quarantine a cask sets lets it run.
cask "simdeck" do
  version "0.3.2"
  sha256 "f759ca2a14c68931b77a1bb1b3d2250929590af0bae739d2a9512723a12ea8fa"

  url "https://github.com/kondaurovDev/simdeck/releases/download/v#{version}/simdeck-#{version}-macos-arm64.tar.gz"
  name "simdeck"
  desc "Command-line driver for the iOS simulator: tap, type, read the screen, Safari"
  homepage "https://github.com/kondaurovDev/simdeck"

  livecheck do
    skip "Written by simdeck's release workflow"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  binary "simdeck"
end
