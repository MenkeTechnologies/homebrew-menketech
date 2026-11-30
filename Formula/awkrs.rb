class Awkrs < Formula
  desc "AWK in Rust — bytecode VM + Cranelift JIT + persistent rkyv bytecode cache"
  homepage "https://github.com/MenkeTechnologies/awkrs"
  license "MIT"
  version "0.5.9"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/awkrs/releases/download/v0.5.9/awkrs-v0.5.9-aarch64-apple-darwin.tar.gz"
      sha256 "761c04e9cd399dcd49aed38f202d561941ecbc6a833affa7d5993ee594da3be5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/awkrs/releases/download/v0.5.9/awkrs-v0.5.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cefb03f75c8b98a0cc4ea793a5665557cc3a10827eaa04aeaeb543940ba0fcc5"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/awkrs/releases/download/v0.5.9/awkrs-v0.5.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b9c03c2ad52d5996feb0dd7587ecad8a928cdd1ac721c6aea60d6a00845498c"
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
