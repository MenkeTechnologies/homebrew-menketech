class ZshrsNativeAll < Formula
  desc "Full zshrs-native install — fat shell + zd client + recorder + daemon"
  homepage "https://github.com/MenkeTechnologies/zshrs-native"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs and zd"
  conflicts_with "zshrs-all", because: "both install zshrs and zd"
  conflicts_with "zshrs-daemon", because: "both install zshrs-daemon and zd"
  conflicts_with "zshrs-native", because: "both install zshrs"
  version "0.1.58"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.58/zshrs-native-all-v0.1.58-aarch64-apple-darwin.tar.gz"
      sha256 "6efbf87451751baae4fa8455db107b83d3d9af1a759f2ee974fc0306615c2fed"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.58/zshrs-native-all-v0.1.58-x86_64-apple-darwin.tar.gz"
      sha256 "d5a4cfa6f62698fa93345eb9cf2684d7f69e0429cb495d6db59c3baf7d8c66c3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.58/zshrs-native-all-v0.1.58-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7026a1a3fa9b0e33dedd4515d2342a551968ace27a3fbf0bfe108aa7dd31547d"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.58/zshrs-native-all-v0.1.58-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bd9badce10a54846e239271573c75782218171689f1066448ea3f27b41fc47c1"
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
    assert_predicate bin/"zd", :exist?
    assert_predicate bin/"zshrs-recorder", :exist?
    assert_predicate bin/"zshrs-daemon", :exist?
  end
end
