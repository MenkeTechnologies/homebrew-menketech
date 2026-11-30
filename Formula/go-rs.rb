class GoRs < Formula
  desc "Compiled Go runtime on the fusevm bytecode VM + Cranelift JIT"
  homepage "https://github.com/MenkeTechnologies/go-rs"
  license "MIT"
  version "0.1.16"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/go-rs/releases/download/v0.1.16/go-rs-v0.1.16-aarch64-apple-darwin.tar.gz"
      sha256 "68b989f1882cdd4782222339f64ea4fa1a5ed79da5a29a16b3e910160841d8cd"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/go-rs/releases/download/v0.1.16/go-rs-v0.1.16-x86_64-apple-darwin.tar.gz"
      sha256 "5e640cecec3cb0208273486377d72309bd4ecfc9634b9a9b5c741bffdf3c13ec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/go-rs/releases/download/v0.1.16/go-rs-v0.1.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "976e059d1a009a71f65b277bed4c16e20e7158faf645bf25786e545f338bb163"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/go-rs/releases/download/v0.1.16/go-rs-v0.1.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d667e2db9474d7f02b0715e09cd11e4586847b34cc4e70e4137289ba2b3dee07"
    end
  end

  def install
    bin.install "go"
  end

  test do
    assert_match "go-rs", shell_output("#{bin}/go version")
  end

  # Static musl tarballs also published at this release:
  #   go-rs-v0.1.16-x86_64-unknown-linux-musl.tar.gz  sha256: 7f7f68d533ed25034ff58a2eab60f829d3729587359bfc31f2455375df87ee34
  #   go-rs-v0.1.16-aarch64-unknown-linux-musl.tar.gz  sha256: 2218096c0e184ebf5091e092fd595a9776f19c1a1e3f942d726cac318a0f640c
end
