class Parley < Formula
  desc "Terminal agent teams with Codex, Claude Code, Pi and Antigravity"
  homepage "https://github.com/zbyhoo/parley"
  url "https://github.com/zbyhoo/parley/archive/refs/tags/v2.3.0.tar.gz"
  sha256 "79519366024c12aefcdaadd50dcf613d8da9ee528467b6e75d4a6e10d49be488"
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
