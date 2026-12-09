class Zshrs < Formula
  desc "First compiled Unix shell — drop-in zsh with bytecode JIT, AOP, worker pool"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  version "0.13.88"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.88/zshrs-v0.13.88-aarch64-apple-darwin.tar.gz"
      sha256 "5b4a28e2a2c0b272255eb13e8f8a01128830a42be7c1468b374c77489794a883"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.88/zshrs-v0.13.88-x86_64-apple-darwin.tar.gz"
      sha256 "432032268124a8cb71376598ff3ee70272cba7a2b91223f93ff96b895e980819"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.88/zshrs-v0.13.88-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a247c07a310ff461ff843e9648acd6ed20481ae53a3eb5fd9266a70f56814410"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.88/zshrs-v0.13.88-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a3e7517505c22e6850d8ecdd3bc247d591ec51dfaf21314ce4392c7024d374b"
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
  #   zshrs-v0.13.88-x86_64-unknown-linux-musl.tar.gz  sha256: 077924338f084f1ff20d93a75e2b067b0bbcc49ab69f6471751c662e38c50c34
  #   zshrs-v0.13.88-aarch64-unknown-linux-musl.tar.gz  sha256: e3625c53aa0361e5086387bcdb1ba6f1985a16cd30fdc7d9b06174fac38738c3
end
