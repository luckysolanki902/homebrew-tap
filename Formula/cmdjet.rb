class Cmdjet < Formula
  desc "Run parallel terminal jobs and inspect incremental logs over MCP"
  homepage "https://github.com/luckysolanki902/cmdjet"
  version "2.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-darwin-arm64.tar.gz"
      sha256 "fbb68f5b0643d2f5272681ae52862d33d35e32909d5e03021110bde31201feb7"
    end
    on_intel do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-darwin-x64.tar.gz"
      sha256 "6d880d4731232d05a7da31c6f941fc81983687df489541ee3088bff27f97e256"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-linux-arm64.tar.gz"
      sha256 "d598a95e7673be669e9fb92b67613c42062baf55a321bffce36a5005ec8dbc1b"
    end
    on_intel do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{version}/cmdjet-linux-x64.tar.gz"
      sha256 "f55c375e3b16a4124023dd7d71fe8f0eca325a1009f638d7d3d98bbb7abcc7a6"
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
