class Zshrs < Formula
  desc "First compiled Unix shell — drop-in zsh with bytecode JIT, AOP, worker pool"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  version "0.13.90"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.90/zshrs-v0.13.90-aarch64-apple-darwin.tar.gz"
      sha256 "975c88efe1816bdbe81d7cdf99065553ad1a896cbf1324365713ca4fc75b7c52"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.90/zshrs-v0.13.90-x86_64-apple-darwin.tar.gz"
      sha256 "91e4d9c8d3e523ebee3c1c34042b046bfd7fb89a57cba4cf1784cde1e7d49d1f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.90/zshrs-v0.13.90-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "592df7b63ca194bcc07b423fa0087413cc76fe612e3bd5176f1a719efc406e01"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.90/zshrs-v0.13.90-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6feb073b344deec2c236003a7c6c1dad05950975b311786ff10c362c0d9da812"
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
  #   zshrs-v0.13.90-x86_64-unknown-linux-musl.tar.gz  sha256: 0f0345da8de1df834f010bf9c85dbec32a1afb50ee907af8363034e24da705b8
  #   zshrs-v0.13.90-aarch64-unknown-linux-musl.tar.gz  sha256: b9d32e14bca10e030925d9d1239f7840496678f1f7f8514681e47e4954839002
end
