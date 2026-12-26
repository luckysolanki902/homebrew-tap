class Cmdjet < Formula
  desc "Run parallel terminal jobs and inspect incremental logs over MCP"
  homepage "https://github.com/luckysolanki902/cmdjet"
  version "2.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-darwin-arm64.tar.gz"
      sha256 "c2789e61e0d574ac0fac4a8ea7088fe7982cb013237a3318f66f9a805734f96b"
    end
    on_intel do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-darwin-x64.tar.gz"
      sha256 "6c147f08138d66f043b040e4fe35384c846ba1f39b909b8be5b8562c62850809"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-linux-arm64.tar.gz"
      sha256 "9ee96959168f1293c61b6a90dca53b29be5e1a68ebaa49b68da76b25fe3c82d2"
    end
    on_intel do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-linux-x64.tar.gz"
      sha256 "a35bce1978950dd69339b483685d5dac5f5c748bfc5f494d21e82989e615bf70"
    end
  end

  def install
    libexec.install Dir["bin/*"]
    bin.install_symlink libexec/"cmdjet"
    doc.install "THIRD_PARTY.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmdjet --version")
    assert_match "compact", shell_output("#{bin}/cmdjet --compact --doctor")
  end
end
