class Awkrs < Formula
  desc "AWK in Rust — bytecode VM + Cranelift JIT + persistent rkyv bytecode cache"
  homepage "https://github.com/MenkeTechnologies/awkrs"
  license "MIT"
  version "0.5.11"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/awkrs/releases/download/v0.5.11/awkrs-v0.5.11-aarch64-apple-darwin.tar.gz"
      sha256 "600e71ff3fc71eb96bea3f69ee431581b5c2208f5a7edb9340d70a76e5821221"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/awkrs/releases/download/v0.5.11/awkrs-v0.5.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea9ec6e95a6b398a32880c74b1d07e802f6ddf45e4157d67808f96e9059bb3d2"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/awkrs/releases/download/v0.5.11/awkrs-v0.5.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ab73995c187430607d8fc9f9eb59fa1b4135acc87a49563e4eb4577ee8db2ca"
    end
  end

  def install
    bin.install "awkrs"
    bin.install "aw"
  end

  test do
    assert_match "hi", shell_output("echo hi | #{bin}/awkrs \x27{print}\x27").strip
  end

  # Static musl tarballs also published at this release:
  #   awkrs-v0.5.11-x86_64-unknown-linux-musl.tar.gz  sha256: eca1a84ddc4417dd81f4682489287e7a0b61cde03edb2642a96a9ae01c8e77a3
  #   awkrs-v0.5.11-aarch64-unknown-linux-musl.tar.gz  sha256: 4090442a5c0a42f71fe8654a8ee7581cbb3c75b33321101abe95dcfbab317107
end
