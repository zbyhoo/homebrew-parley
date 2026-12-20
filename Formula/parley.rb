class Parley < Formula
  desc "Peer messaging between Codex CLI, Claude Code, Pi and OpenCode"
  homepage "https://github.com/zbyhoo/parley"
  url "https://github.com/zbyhoo/parley/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "b1fe780163b16e85f7be5e2f6ca456223dd2b1edd6ef4cecb5659683c71f5f42"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--bin", "parley", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parley --version")
  end
end
