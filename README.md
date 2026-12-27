# BrokeDevCoding Homebrew tap

```sh
brew tap BrokeDevCoding/tap
brew install tokentill                  # command-line app (macOS and Linux)
brew install --cask tokentill-desktop   # desktop app (macOS)
```

Update with `brew upgrade`. If Homebrew asks you to trust the tap first, run `brew trust BrokeDevCoding/tap`. Both packages download the release from [BrokeDevCoding/tokentill](https://github.com/BrokeDevCoding/tokentill/releases) and verify it against the SHA-256 digest stored in this tap.

The macOS app is ad hoc signed and not notarized. If macOS blocks it, Control-click **TokenTill** in Applications, choose **Open** and confirm. On Linux, desktop users can install the `.deb` from the release page.

## Releasing a new version

Update `version` and every `sha256` in `Formula/tokentill.rb` and `Casks/tokentill-desktop.rb` from the release's `SHA256SUMS.txt`. Then run:

```sh
brew style Formula Casks
brew audit --strict --online BrokeDevCoding/tap/tokentill
brew audit --strict --online --cask BrokeDevCoding/tap/tokentill-desktop
brew test BrokeDevCoding/tap/tokentill
```

Sign each commit (`git commit -S`).
