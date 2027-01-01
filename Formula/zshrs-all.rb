class ZshrsAll < Formula
  desc "Full zshrs install — shell + zd client + recorder + daemon"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs and zd"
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
    bin.install "zshrs"
    bin.install "zd"
    bin.install "zshrs-recorder"
    bin.install "zshrs-daemon"
  end

  test do
    assert_match "hi", shell_output("#{bin}/zshrs -c 'echo hi'")
    assert_predicate bin/"zshrs-recorder", :exist?
    assert_predicate bin/"zshrs-daemon", :exist?
  end

  # Static musl tarballs also published at this release:
  #   zshrs-all-v0.13.91-x86_64-unknown-linux-musl.tar.gz  sha256: 52e142b97754be4e7dee569e888c3297f8ac3102cc0d3d82c786616f46e3d4fa
  #   zshrs-all-v0.13.91-aarch64-unknown-linux-musl.tar.gz  sha256: 6e22c1f16e174484920df396307136f1e9a7e3f1f818330b06bd25166bef53ca
end
