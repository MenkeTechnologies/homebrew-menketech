class Groovyrs < Formula
  desc "Compiled Groovy runtime on the fusevm bytecode VM + Cranelift JIT (no JVM)"
  homepage "https://github.com/MenkeTechnologies/groovyrs"
  license "MIT"
  version "0.1.16"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/groovyrs/releases/download/v0.1.16/groovyrs-v0.1.16-aarch64-apple-darwin.tar.gz"
      sha256 "0ddc310b3aab6a010ade4b645ca06f55a62c1954b1ddba15cbbe9961e0400b57"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/groovyrs/releases/download/v0.1.16/groovyrs-v0.1.16-x86_64-apple-darwin.tar.gz"
      sha256 "25c6aa4fd3f254db9d6e4923cd0d04d52fa0dffbf860ac61ca76bde76145dec5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/groovyrs/releases/download/v0.1.16/groovyrs-v0.1.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9385f3a93dd71c11e7f46816becc69bdf4a2080363e7f24582055f472782c497"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/groovyrs/releases/download/v0.1.16/groovyrs-v0.1.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab43092e76cc73770fa47a1da594403f101ff5569743c25a30158ee4f11adf86"
    end
  end

  def install
    bin.install "groovy"
  end

  test do
    (testpath/"t.groovy").write("println(6*7)")
    assert_match "42", shell_output("#{bin}/groovy #{testpath}/t.groovy")
  end

  # Static musl tarballs also published at this release:
  #   groovyrs-v0.1.16-x86_64-unknown-linux-musl.tar.gz  sha256: 89ce868d0f3ba020d7b4ac11431cde2504d71e8087d1053aaadef1c1e106a840
  #   groovyrs-v0.1.16-aarch64-unknown-linux-musl.tar.gz  sha256: c546b8425a41c45a1f6d05c0eb5852dfdbeb33027747f95b47aad77c014e353e
end
