class Parley < Formula
  desc "Terminal agent teams with Codex, Claude Code, Pi and Antigravity"
  homepage "https://github.com/zbyhoo/parley"
  url "https://github.com/zbyhoo/parley/archive/refs/tags/v2.10.0.tar.gz"
  sha256 "4b45aa0905e92d22e0e3f8d468233153b4148614f2bd1ca8233c9f9a5a9941a8"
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
