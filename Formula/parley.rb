class Parley < Formula
  desc "Terminal agent teams with Codex, Claude Code, Pi and Antigravity"
  homepage "https://github.com/zbyhoo/parley"
  url "https://github.com/zbyhoo/parley/archive/refs/tags/v2.4.0.tar.gz"
  sha256 "ad9095aa89e33eb7a1d639e20579dfb76841e69d423ef1fd02429a1df8073aaa"
  license "MIT"

  depends_on "rust" => :build
  depends_on "sqlite" if OS.linux?

  def install
    system "cargo", "install", "--bin", "parley", *std_cargo_args
  end

  def caveats
    <<~EOS
      Przed aktualizacją z 1.x wyłącz autostart usługi i zatrzymaj harmonogramy.
      https://github.com/zbyhoo/parley/blob/main/docs/compatibility.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/parley --version")
  end
end
