class LinearCli < Formula
  desc "Fast CLI for Linear issues"
  homepage "https://github.com/nikpietanze/linear-cli"
  url "https://github.com/nikpietanze/linear-cli/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3c796de68a4fcc85fa869a7c66d646217cb301e85ea10d7c1c8c968cb50d25fa"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", "-ldflags=-s -w", "-o", bin/"linear-cli", "."
  end

  test do
    assert_match "linear-cli", shell_output("#{bin}/linear-cli --help")
  end
end
