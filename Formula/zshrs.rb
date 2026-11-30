class Zshrs < Formula
  desc "First compiled Unix shell — drop-in zsh with bytecode JIT, AOP, worker pool"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  version "0.13.87"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.87/zshrs-v0.13.87-aarch64-apple-darwin.tar.gz"
      sha256 "855471d4c3d1c401d3569166b05d0f2251b406645d5e6fb0f3c062fdbe27f868"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.87/zshrs-v0.13.87-x86_64-apple-darwin.tar.gz"
      sha256 "25159f2b7dc4ed4a0285ad064714ff8570ba4434ef171fb3f651cb18fa5d4fa4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.87/zshrs-v0.13.87-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4467fb5b78b5e35589eb4706ff22db017d93386cb78b9bdb6fceb6824563ca1f"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.87/zshrs-v0.13.87-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "35b69de66a832c6da4e46525ac4d844cef7b07da2bfd73dcc9561469900bf76d"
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
  #   zshrs-v0.13.87-x86_64-unknown-linux-musl.tar.gz  sha256: ddb029f896ca4077a08ab12875e1c1a7a2ef6dac7bba7a0ab8d146218314ff75
  #   zshrs-v0.13.87-aarch64-unknown-linux-musl.tar.gz  sha256: 65a70f25ba03171cd27806e58d76158452d05e8ec5c337d05591e678592b2482
end
