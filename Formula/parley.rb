class Parley < Formula
  desc "Terminal agent teams with Codex, Claude Code, Pi and Antigravity"
  homepage "https://github.com/zbyhoo/parley"
  url "https://github.com/zbyhoo/parley/archive/refs/tags/v0.11.0.tar.gz"
  sha256 "ce9778c96d725600ef058fe743bb2a552fd30d030c73d8953a8a69086e86a72a"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--bin", "parley", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parley --version")
  end
end
