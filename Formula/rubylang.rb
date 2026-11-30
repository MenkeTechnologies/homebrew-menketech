class Rubylang < Formula
  desc "Compiled Ruby runtime on the fusevm bytecode VM + Cranelift JIT"
  homepage "https://github.com/MenkeTechnologies/rubylang"
  license "MIT"
  version "0.1.20"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.20/rubylang-v0.1.20-aarch64-apple-darwin.tar.gz"
      sha256 "871f0d922a3a0d42a42dfd405c97877cdb9a2084a097eec8e3ba0c3dd1556e50"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.20/rubylang-v0.1.20-x86_64-apple-darwin.tar.gz"
      sha256 "f71dd239893c99a227edde0dd60c633d69813d4fd52e7c04ad42738f558e3a5f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.20/rubylang-v0.1.20-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a933a93997cc91c9974058041f1f98ea34441af86f1c376af412dd8e33f81b09"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.20/rubylang-v0.1.20-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae940e010d220007defbb6aa0b6c86fccb34c8b9a7a9f5d5e3fdbfc5bf2115d9"
    end
  end

  def install
    bin.install "ruby"
  end

  test do
    assert_match "42", shell_output("#{bin}/ruby -e 'puts 6*7'")
  end
end
