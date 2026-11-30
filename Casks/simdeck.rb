# Filled with the version and the tarball's SHA-256 by the release workflow, pushed to
# kondaurovDev/homebrew-tap as Casks/simdeck.rb. The binary is signed and notarized:
# the quarantine a cask sets lets it run.
cask "simdeck" do
  version "0.3.0"
  sha256 "42090a6c9c205df08302a1428456418856a852a3c3a427e2c25127f1a97ed706"

  url "https://github.com/kondaurovDev/simdeck/releases/download/v#{version}/simdeck-#{version}-macos-arm64.tar.gz"
  name "simdeck"
  desc "Command-line driver for the iOS simulator: tap, type, read the screen, Safari"
  homepage "https://github.com/kondaurovDev/simdeck"

  livecheck do
    skip "Written by simdeck's release workflow"
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  binary "simdeck"
end
