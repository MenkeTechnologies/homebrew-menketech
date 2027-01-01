class ZshrsNativeAll < Formula
  desc "Full zshrs-native install — fat shell + zd client + recorder + daemon"
  homepage "https://github.com/MenkeTechnologies/zshrs-native"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs and zd"
  conflicts_with "zshrs-all", because: "both install zshrs and zd"
  conflicts_with "zshrs-daemon", because: "both install zshrs-daemon and zd"
  conflicts_with "zshrs-native", because: "both install zshrs"
  version "0.1.59"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.59/zshrs-native-all-v0.1.59-aarch64-apple-darwin.tar.gz"
      sha256 "df7e851db9c671cc65663b6fc91ca110214a83794e3b2e016fd74b8016ae0669"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.59/zshrs-native-all-v0.1.59-x86_64-apple-darwin.tar.gz"
      sha256 "3299f60099732ca2507860867a279151d4c59b26589a7c5605769a815d260241"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.59/zshrs-native-all-v0.1.59-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e97f3233f958548df8838caed44868ecfc7a99cbfa2ead32505eddfa5e8d94b8"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.59/zshrs-native-all-v0.1.59-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c96687d6cd571a1f700f84cc7a918dad8e5475b85a9a58289962cbb1e5092c9"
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
