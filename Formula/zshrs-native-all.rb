class ZshrsNativeAll < Formula
  desc "Full zshrs-native install — fat shell + zd client + recorder + daemon"
  homepage "https://github.com/MenkeTechnologies/zshrs-native"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs and zd"
  conflicts_with "zshrs-all", because: "both install zshrs and zd"
  conflicts_with "zshrs-daemon", because: "both install zshrs-daemon and zd"
  conflicts_with "zshrs-native", because: "both install zshrs"
  version "0.1.57"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.57/zshrs-native-all-v0.1.57-aarch64-apple-darwin.tar.gz"
      sha256 "a029a6325a6d3a9fe9a426d3e89b4b36203830be7109b7235aed7dde6b520894"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.57/zshrs-native-all-v0.1.57-x86_64-apple-darwin.tar.gz"
      sha256 "a3a864fabecc7c8852e4fd25236affd3d7e36fc199c3d0d68b4f897f0286d22b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.57/zshrs-native-all-v0.1.57-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ecfabf28b5833b2b054f65643b83d1996bf3292b237e23d64948b3d5a95fee0c"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.57/zshrs-native-all-v0.1.57-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0fcecba8ba1bd2fb12d68fbcefa68223f1757eb6bd6221363658c7cc30ac1ca"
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
