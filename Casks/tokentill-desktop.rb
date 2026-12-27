cask "tokentill-desktop" do
  version "0.1.0"
  sha256 "dcfc983bd36f6ed026cf83663d0e2f98abd620d9050e9d672589b36d5de936c0"

  url "https://github.com/BrokeDevCoding/tokentill/releases/download/v#{version}/TokenTill-Desktop-#{version}-macOS-universal.zip",
      verified: "github.com/BrokeDevCoding/tokentill/"
  name "TokenTill"
  desc "Keep tabs on your AI spending from local usage records"
  homepage "https://github.com/BrokeDevCoding/tokentill"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "TokenTill.app"

  zap trash: [
    "~/.cache/tokentill",
    "~/Library/Caches/tokentill",
  ]

  caveats <<~EOS
    TokenTill is ad hoc signed, not Apple notarized. If macOS blocks the first launch,
    Control-click TokenTill in Applications, choose Open and confirm.
    Update with `brew upgrade --cask tokentill-desktop`.
  EOS
end
