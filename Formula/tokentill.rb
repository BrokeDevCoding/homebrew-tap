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
    url "https://github.com/BrokeDevCoding/tokentill/releases/download/v0.2.0/tokentill-cli-0.2.0-macOS-universal.zip"
    sha256 "be5b7a4b926b20ed82ba5ebfdf87c21db1d96bbdd607e0700818b09dbcc80ff0"
  elsif Hardware::CPU.arm?
    url "https://github.com/BrokeDevCoding/tokentill/releases/download/v0.2.0/tokentill-cli-0.2.0-linux-arm64.tar.gz"
    sha256 "07858ad3bca2c6833e2d135eb1b7126ddbd3adce77b68989fba4f1724a136873"
  else
    url "https://github.com/BrokeDevCoding/tokentill/releases/download/v0.2.0/tokentill-cli-0.2.0-linux-amd64.tar.gz"
    sha256 "5ad5e96e4bcbb9e718b187bfba160e916f09f090f1000795e2251aca04bf77e4"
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
