class Parley < Formula
  desc "Terminal agent teams with Codex, Claude Code, Pi and Antigravity"
  homepage "https://github.com/zbyhoo/parley"
  url "https://github.com/zbyhoo/parley/archive/refs/tags/v2.2.1.tar.gz"
  sha256 "a6350538350cdca3cf93112d3d9647dea5ae953681caa8ad9a6e47b6b1ab782d"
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
