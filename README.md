# homebrew-tap

Homebrew casks for two command-line tools, each written here by its own release workflow:

| Cask | What it is | Platforms |
| --- | --- | --- |
| [procdeck](https://github.com/kondaurovDev/procdeck) | Dev-process multiplexer with a web UI | macOS and Linux, arm64 and x86-64 |
| [simdeck](https://github.com/kondaurovDev/simdeck) | Command-line driver for the iOS simulator | macOS 15+, Apple silicon |

## Install

```sh
brew install --cask kondaurovDev/tap/procdeck
brew install --cask kondaurovDev/tap/simdeck
```

Since Homebrew 6, a tap that is not Homebrew's own has to be trusted before its casks load.
Installing by the full name, as above, trusts that one cask. By the short name, trust it
first:

```sh
brew tap kondaurovDev/tap
brew trust --cask kondaurovdev/tap/simdeck
brew install --cask simdeck
```

### simdeck 0.1.x was a formula

simdeck 0.1.0 and 0.1.1 were installed as a formula. `brew update` reports that it moved
to a cask, but does not switch an install by itself. Do it once by hand:

```sh
brew trust --cask kondaurovdev/tap/simdeck
brew uninstall --formula --force simdeck
brew install --cask kondaurovdev/tap/simdeck
```

## Rules of this tap

For whoever adds a tool here or changes how one is released.

**Casks only, never edited by hand.** A tool's release workflow writes `Casks/<tool>.rb`
on every version tag: procdeck through GoReleaser, simdeck from the template
`packaging/homebrew/simdeck.cask.rb` in its repository. A change to a cask is a change to
that template or config, followed by a release.

**The macOS binaries are signed and notarized.** Homebrew sets the quarantine flag on
everything a cask installs, and Gatekeeper lets a quarantined binary run only when it is
signed with a Developer ID, under the hardened runtime, and notarized by Apple. An
unsigned binary in a cask is blocked on first run; Homebrew has been retiring such casks
since 5.0. A formula skips the quarantine flag, which is how simdeck 0.1.x shipped
unsigned, and why it is not the way to ship a prebuilt binary.

**What a release workflow needs** in its own repository:

| Name | Kind | What |
| --- | --- | --- |
| `HOMEBREW_TAP_TOKEN` | secret | a token with contents write access to this repository |
| `MACOS_SIGN_P12` | secret | the Developer ID Application certificate and key, base64 |
| `MACOS_SIGN_PASSWORD` | secret | the password of that `.p12` |
| `MACOS_NOTARY_KEY` | secret | the App Store Connect API key (`.p8`), base64 |
| `MACOS_NOTARY_KEY_ID` | variable | that key's id |
| `MACOS_NOTARY_ISSUER_ID` | variable | the App Store Connect issuer id |

A rejected notarization fails the release before anything is published.

**A formula that becomes a cask** is removed from `Formula/` and mapped in
`tap_migrations.json` (`"simdeck": "kondaurovdev/tap/simdeck"`), in the same commit as
the cask. Homebrew then tells people with the formula where it went; the three commands
above finish the move.
