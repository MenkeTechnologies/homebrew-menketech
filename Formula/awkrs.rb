class Awkrs < Formula
  desc "AWK in Rust — bytecode VM + Cranelift JIT + persistent rkyv bytecode cache"
  homepage "https://github.com/MenkeTechnologies/awkrs"
  license "MIT"
  version "0.5.10"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/awkrs/releases/download/v0.5.10/awkrs-v0.5.10-aarch64-apple-darwin.tar.gz"
      sha256 "91f1c4cec1ce40c5250cd618b245f549daeaffb9919fec43f5ab967ec211042d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/awkrs/releases/download/v0.5.10/awkrs-v0.5.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5656e7f4e67fe987a737e1c420a781a7570f3e41f44f64275e3e7183e115c5c5"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/awkrs/releases/download/v0.5.10/awkrs-v0.5.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d117c8063ce676c2eab1aa3f1dc84cce29ade0b0e4f66d14e35f9f792118a8e"
    end
  end

  def install
    bin.install "awkrs"
    bin.install "aw"
  end

  test do
    assert_match "hi", shell_output("echo hi | #{bin}/awkrs \x27{print}\x27").strip
  end
end
