class Parley < Formula
  desc "Peer messaging between Codex CLI, Claude Code, Pi and OpenCode"
  homepage "https://github.com/zbyhoo/parley"
  url "https://github.com/zbyhoo/parley/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "c494afde206d0e0284fe22ac685cc56e0fe770cc174ddfad5472e738ca94b31d"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--bin", "parley", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parley --version")
  end
end
