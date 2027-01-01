class ZshrsDaemon < Formula
  desc "Daemon and zd client from zshrs — for users of other shells (bash/fish/zsh)"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  conflicts_with "zshrs-all", because: "both install zd and zshrs-daemon"
  conflicts_with "zshrs", because: "both install zd"
  version "0.13.91"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.91/zshrs-all-v0.13.91-aarch64-apple-darwin.tar.gz"
      sha256 "0ae11e11123b2253c5943d38d5da14cfae94d5992e45f73e90e5112631f5b0c6"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.91/zshrs-all-v0.13.91-x86_64-apple-darwin.tar.gz"
      sha256 "10c02b1383c7f7ca09a223b8db6c467fb0dc298c65ccd3b6de2ffc2d1331b166"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.91/zshrs-all-v0.13.91-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f44f4adaabbdab66da4d42470754ef0dbc423095f80d72fad8b291dba9b0491e"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.91/zshrs-all-v0.13.91-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa8e433feb7bd508882d494650ece2e24d585299feea9e279d2aae7fbc449a20"
    end
  end

  def install
    bin.install "zshrs-daemon"
    bin.install "zd"
  end

  test do
    assert_match "zshrs-daemon #{version}", shell_output("#{bin}/zshrs-daemon --version")
    assert_match "zd #{version}", shell_output("#{bin}/zd --version")
  end
end
