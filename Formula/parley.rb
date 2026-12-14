class Parley < Formula
  desc "Peer messaging between AI agent CLIs started from your terminal"
  homepage "https://github.com/zbyhoo/parley"
  url "https://github.com/zbyhoo/parley/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "d226835f66bd503e1db536acb2af00696cae3e28b22a583917874a18e63bcf0f"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", "--bin", "parley", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parley --version")
  end
end
