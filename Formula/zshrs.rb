class Zshrs < Formula
  desc "First compiled Unix shell — drop-in zsh with bytecode JIT, AOP, worker pool"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  version "0.13.91"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.91/zshrs-v0.13.91-aarch64-apple-darwin.tar.gz"
      sha256 "9be02c22639e3c73d6dae061eba55a4e7825335b11f07f1f574fda2b07de5efb"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.91/zshrs-v0.13.91-x86_64-apple-darwin.tar.gz"
      sha256 "c9660e5cd4cba5d6d9b50adb0dfc0a6c49352c8bc1acc17595fa145ac422b480"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.91/zshrs-v0.13.91-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5dcc83325fd95e711e6e29f8a34f83bb5f321b8db80b107f236bf0928b901b83"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.91/zshrs-v0.13.91-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ffc5e5e0ebd35c39903ae938fbd290abee5b4029be5b7cf7da5866c2782af086"
    end
  end

  def install
    bin.install "zshrs"
    bin.install "zd"
  end

  test do
    assert_match "hi", shell_output("#{bin}/zshrs -c 'echo hi'")
  end

  # Static musl tarballs also published at this release:
  #   zshrs-v0.13.91-x86_64-unknown-linux-musl.tar.gz  sha256: bd0199d859a4755486e63f6aa9527426b274b84d4f0f8ceb69d3f77971578290
  #   zshrs-v0.13.91-aarch64-unknown-linux-musl.tar.gz  sha256: 4cbdff0fd546315d535262341af8e11dcec646dd05c56c480de568ec4caf31fe
end
