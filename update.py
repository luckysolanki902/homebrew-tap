"""Render the CmdJet formula from the verified release checksums."""

import re
import sys
from pathlib import Path

version = sys.argv[1]
assert re.fullmatch(r"\d+\.\d+\.\d+", version)
checksums = {}
for line in Path(sys.argv[2]).read_text().splitlines():
    digest, name = line.split()
    assert re.fullmatch("[0-9a-f]{64}", digest)
    checksums[name.removeprefix("./")] = digest

formula = f'''class Cmdjet < Formula
  desc "Run parallel terminal jobs and inspect incremental logs over MCP"
  homepage "https://github.com/luckysolanki902/cmdjet"
  version "{version}"
  license "MIT"
'''
for os_name, target in (("macos", "darwin"), ("linux", "linux")):
    formula += f"\n  on_{os_name} do\n"
    for chip, arch in (("arm", "arm64"), ("intel", "x64")):
        name = f"cmdjet-{target}-{arch}.tar.gz"
        formula += f'''    on_{chip} do
      url "https://github.com/luckysolanki902/cmdjet/releases/download/v#{{version}}/{name}"
      sha256 "{checksums[name]}"
    end
'''
    formula += "  end\n"
formula += """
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
"""
Path("Formula/cmdjet.rb").write_text(formula)
