class Zshrs < Formula
  desc "First compiled Unix shell — drop-in zsh with bytecode JIT, AOP, worker pool"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  version "0.13.89"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.89/zshrs-v0.13.89-aarch64-apple-darwin.tar.gz"
      sha256 "1c8cd212452791e843e8450002dec05a62a18b5139a01ab320cfafaf639f67ae"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.89/zshrs-v0.13.89-x86_64-apple-darwin.tar.gz"
      sha256 "67af922c49623cd660240b4ec867749f1b09e6e68c1e4ab9c1ec37e02cd52f3b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.89/zshrs-v0.13.89-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2732ddf4993744895621ef6f907b39276818b0286c44ce8a3ce5e7082d48fc45"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.89/zshrs-v0.13.89-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4669b9852fd9f4514f50461d993d06e96ceae4207c33519e5b55ad2c9ec07d8e"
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
  #   zshrs-v0.13.89-x86_64-unknown-linux-musl.tar.gz  sha256: e1719a28b7c2020aea6ad2d6eef4738968a785900a6c7d37d6adb3adfd5a70cf
  #   zshrs-v0.13.89-aarch64-unknown-linux-musl.tar.gz  sha256: 6723322834f8d4adc16066f2372d05660fe017a428e31d7d234ddf85ce40aaa9
end
