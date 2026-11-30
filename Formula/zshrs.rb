class Zshrs < Formula
  desc "First compiled Unix shell — drop-in zsh with bytecode JIT, AOP, worker pool"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  version "0.13.86"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.86/zshrs-v0.13.86-aarch64-apple-darwin.tar.gz"
      sha256 "2fd5512f4467dfbc6cc895c22201bc4af65b3d726e36664bc422dc67014e9182"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.86/zshrs-v0.13.86-x86_64-apple-darwin.tar.gz"
      sha256 "4a3e76fa60cea3a2540283e694a704d9c8be66f1ea290343edb48cd68a8fd321"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.86/zshrs-v0.13.86-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96e711ad6bab097645354ecaa1dfa2d3c5316d4e77cb6497cc5ededa6f75fd89"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.86/zshrs-v0.13.86-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d161e316d450bde294a6a16422970e0bac31e7e16b653e8cee0cdc65e364b0b"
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
  #   zshrs-v0.13.86-x86_64-unknown-linux-musl.tar.gz  sha256: 8a284d222aa59939c1f5d0ab61650a49ded695fa3ef9d5503cd27ef2de39b449
  #   zshrs-v0.13.86-aarch64-unknown-linux-musl.tar.gz  sha256: e25101bcfdfad8ded81d5ced59a0d4767168c610b996f238cb75b222f5d8ee0e
end
