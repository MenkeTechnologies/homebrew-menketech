class ZshrsNative < Formula
  desc "Fat zshrs build with git, arb and stryke compiled in as no-fork builtins"
  homepage "https://github.com/MenkeTechnologies/zshrs-native"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs"
  conflicts_with "zshrs-all", because: "both install zshrs"
  version "0.1.57"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.57/zshrs-native-v0.1.57-aarch64-apple-darwin.tar.gz"
      sha256 "d4787d1f9896210410f20bac855459becdd010d84b4b75f66dabe5b192b5327b"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.57/zshrs-native-v0.1.57-x86_64-apple-darwin.tar.gz"
      sha256 "8d572d88db25f5460ea4f2a7cd19d80033866121842405ec7094853b1d4938c0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.57/zshrs-native-v0.1.57-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cba67672af2a67f5f7dab236af4932734209e7018914862f2f2ec291f0bda868"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.57/zshrs-native-v0.1.57-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4efda82d84e144185a9f5f39d1698b8e1618c68b1fef22b390aee5faadcedd63"
    end
  end

  def install
    bin.install "zshrs"
  end

  test do
    assert_match "hi", shell_output("#{bin}/zshrs -c 'echo hi'")
  end

  # Static musl tarballs also published at this release:
  #   zshrs-native-v0.1.57-x86_64-unknown-linux-musl.tar.gz  sha256: 91f30ae4581c84edaac89121679cad2f33e120f9e595c820d5c30300d6bc9803
  #   zshrs-native-v0.1.57-aarch64-unknown-linux-musl.tar.gz  sha256: 77395e57a72e8c9191bbb17166604c77bfb39f9e70edc2693390e18dfd4ad794
end
