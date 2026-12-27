class Tokentill < Formula
  desc "Keep tabs on your AI spending from local usage records"
  homepage "https://github.com/BrokeDevCoding/tokentill"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  depends_on macos: :sequoia

  if OS.mac?
    url "https://github.com/BrokeDevCoding/tokentill/releases/download/v0.1.0/tokentill-cli-0.1.0-macOS-universal.zip"
    sha256 "5e5ce9a6ae51086fd7d5d6247877f246fed64bd133154bcf331f7680a80206f7"
  elsif Hardware::CPU.arm?
    url "https://github.com/BrokeDevCoding/tokentill/releases/download/v0.1.0/tokentill-cli-0.1.0-linux-arm64.tar.gz"
    sha256 "0201cce8f8b582a7bdfbb70071c885296e9b36b30e994f76ebed8ae89bde91b4"
  else
    url "https://github.com/BrokeDevCoding/tokentill/releases/download/v0.1.0/tokentill-cli-0.1.0-linux-amd64.tar.gz"
    sha256 "cded0dcfbc7f22df4adf37c2211c1a3a7200beb0b6a6760ac4c33d4dcadb04db"
  end

  def install
    # Linux builds find libwgpu_native.so in a lib directory next to the executable.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"tokentill"
  end

  def caveats
    <<~EOS
      Update with `brew upgrade tokentill`. The in-app update links open GitHub downloads.
      Disable background update checks with TOKENTILL_NO_UPDATE_CHECK=1.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokentill --version")

    ENV["HOME"] = testpath
    ENV["XDG_CACHE_HOME"] = testpath/"cache"
    ENV["TOKENTILL_NO_UPDATE_CHECK"] = "1"
    assert_match "\"messages\":0", shell_output("#{bin}/tokentill --fresh --json").delete(" \n")
  end
end
