cask "tokentill-desktop" do
  version "0.2.0"
  sha256 "a434a2899d1b37dd66d5eb2db203141e1eec9b906819f1068dcf78719e448c69"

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
