class Parley < Formula
  desc "Peer messaging between Codex CLI, Claude Code, Pi and OpenCode"
  homepage "https://github.com/zbyhoo/parley"
  url "https://github.com/zbyhoo/parley/archive/refs/tags/v0.7.1.tar.gz"
  sha256 "5714edf64eee7c4f43dac169a3809021239821935388180ecdd07531cd84068f"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--bin", "parley", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parley --version")
  end
end
