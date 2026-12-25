class Cmdjet < Formula
  desc "Run parallel terminal jobs and inspect incremental logs over MCP"
  homepage "https://github.com/luckysolanki902/cmdjet"
  version "2.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-darwin-arm64.tar.gz"
      sha256 "02ed9fc3aeb5f27b7657047c83bb2052bdc45b756297a6b717b36273f47fc7df"
    end
    on_intel do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-darwin-x64.tar.gz"
      sha256 "3ae280e708c1f2787a5d70865c351faf3386216735e40744d32cc40b688434b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-linux-arm64.tar.gz"
      sha256 "abf63c1696349043a165b95eaa4791bb8e254747bba8076ba1c5e0a15932c5c4"
    end
    on_intel do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-linux-x64.tar.gz"
      sha256 "59803abf5c3281c63f6882cda35e6ee39fee48617e258576de1c90c0fcbc56d8"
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
