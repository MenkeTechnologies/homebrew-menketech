class ZshrsNativeAll < Formula
  desc "Full zshrs-native install — fat shell + zd client + recorder + daemon"
  homepage "https://github.com/MenkeTechnologies/zshrs-native"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs and zd"
  conflicts_with "zshrs-all", because: "both install zshrs and zd"
  conflicts_with "zshrs-daemon", because: "both install zshrs-daemon and zd"
  conflicts_with "zshrs-native", because: "both install zshrs"
  version "0.1.60"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.60/zshrs-native-all-v0.1.60-aarch64-apple-darwin.tar.gz"
      sha256 "d40df4e062aa331dc7d38c75facb7b2e43e59e7951001914df86f6cb6042b222"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.60/zshrs-native-all-v0.1.60-x86_64-apple-darwin.tar.gz"
      sha256 "0b588096c22fcd7197e13cf8564ed64536a9854dc1e34f91ac49a43a332e3861"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.60/zshrs-native-all-v0.1.60-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06125e4b57612ca5d08c7c6df06742f97ee6f1289dcc32dc03f2dd2e0489862d"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.60/zshrs-native-all-v0.1.60-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29bf4ffede08e0d5f27e53ac155b51f9795dc76e457aae874737086bda9e84b7"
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
