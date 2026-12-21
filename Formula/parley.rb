class Parley < Formula
  desc "Peer messaging between Codex CLI, Claude Code, Pi and OpenCode"
  homepage "https://github.com/zbyhoo/parley"
  url "https://github.com/zbyhoo/parley/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "9329cba1401c3a282bcd60aefbf739b428a765a4d65d5ec5423ef2ad595f7c18"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--bin", "parley", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parley --version")
  end
end
