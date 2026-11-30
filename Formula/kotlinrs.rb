class Kotlinrs < Formula
  desc "Compiled Kotlin runtime on the fusevm bytecode VM + Cranelift JIT (no JVM)"
  homepage "https://github.com/MenkeTechnologies/kotlinrs"
  license "MIT"
  version "0.1.12"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/kotlinrs/releases/download/v0.1.12/kotlinrs-v0.1.12-aarch64-apple-darwin.tar.gz"
      sha256 "0096f33e5efcf98fdcd059d666ec6b711459fb4bf36e10a02da559499c1e3682"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/kotlinrs/releases/download/v0.1.12/kotlinrs-v0.1.12-x86_64-apple-darwin.tar.gz"
      sha256 "42df677bd1bc517ec87834a71e9f3c629a9bbe82c033ee245a4b4aaa9c4f3149"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/kotlinrs/releases/download/v0.1.12/kotlinrs-v0.1.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1dd7baec275c8bad3257d33c07ac1a7719931fdc71bb4f5a61c61f844599a5dc"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/kotlinrs/releases/download/v0.1.12/kotlinrs-v0.1.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf8d68a81621757d40c6b8d833cfae30034e6db57bf5c341fc231d26cf543b05"
    end
  end

  def install
    bin.install "kotlin"
  end

  test do
    (testpath/"t.kt").write("fun main() { println(6*7) }")
    assert_match "42", shell_output("#{bin}/kotlin #{testpath}/t.kt")
  end

  # Static musl tarballs also published at this release:
  #   kotlinrs-v0.1.12-x86_64-unknown-linux-musl.tar.gz  sha256: c105e6cb470d4ed02458445b3d39dcaebf5700f582aa3ddd2176f8a4aa4d8adc
  #   kotlinrs-v0.1.12-aarch64-unknown-linux-musl.tar.gz  sha256: 654600bc00edc593acaab5955a7d9f72eab5226920aabab8d4f5b66449da8dd3
end
