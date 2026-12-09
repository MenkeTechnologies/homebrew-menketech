class ZshrsNativeAll < Formula
  desc "Full zshrs-native install — fat shell + zd client + recorder + daemon"
  homepage "https://github.com/MenkeTechnologies/zshrs-native"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs and zd"
  conflicts_with "zshrs-all", because: "both install zshrs and zd"
  conflicts_with "zshrs-daemon", because: "both install zshrs-daemon and zd"
  conflicts_with "zshrs-native", because: "both install zshrs"
  version "0.1.56"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.56/zshrs-native-all-v0.1.56-aarch64-apple-darwin.tar.gz"
      sha256 "04e3155acb2c655be061220f353c24599f438fbf9e2d780b9bbc0af2e276a969"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.56/zshrs-native-all-v0.1.56-x86_64-apple-darwin.tar.gz"
      sha256 "68a9f50b8fa8e93889a6ec1e70ff0b88f7304b4586c6bc8b100a37a1a69f9f06"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.56/zshrs-native-all-v0.1.56-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0775f63813e29ab73abb9e93f0c7cc02afc942d6092dad883a46f9affb63dbed"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.56/zshrs-native-all-v0.1.56-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "349d4b925b3388e03bc472c7973767e7e88ae3bdbdea27be669e1cc93a67fcdc"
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
