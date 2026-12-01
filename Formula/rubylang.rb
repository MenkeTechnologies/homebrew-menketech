class Rubylang < Formula
  desc "Compiled Ruby runtime on the fusevm bytecode VM + Cranelift JIT"
  homepage "https://github.com/MenkeTechnologies/rubylang"
  license "MIT"
  version "0.1.21"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.21/rubylang-v0.1.21-aarch64-apple-darwin.tar.gz"
      sha256 "df6667c66fac0432faa279c9309210cce9e6916edf4d79edae7270f4cf72d000"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.21/rubylang-v0.1.21-x86_64-apple-darwin.tar.gz"
      sha256 "e41a93c1c4789187b587a9e182d0a7e2f2545d0ffa20ecb7b4c309f130124fbf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.21/rubylang-v0.1.21-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94672b69654366f89fa8ba82e41ab1c9ef13544328f9cba4944ae67e8265aeeb"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.21/rubylang-v0.1.21-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "02590228710fcb74769838329ef68a21bd27b17bef77e7f666a51983a04d9535"
    end
  end

  def install
    bin.install "ruby"
  end

  test do
    assert_match "42", shell_output("#{bin}/ruby -e 'puts 6*7'")
  end

  # Static musl tarballs also published at this release:
  #   rubylang-v0.1.21-x86_64-unknown-linux-musl.tar.gz  sha256: fd77e16c9cbec4dde3df3bd73390c922ec3de0006791ea30c6b3bc6b81aa2783
  #   rubylang-v0.1.21-aarch64-unknown-linux-musl.tar.gz  sha256: 817c8a0b07e8b86838e8f646d280a2887e11b8d3962e7dba017d2e1758af7dda
end
