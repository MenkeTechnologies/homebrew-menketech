class ZshrsNative < Formula
  desc "Fat zshrs build with git, arb and stryke compiled in as no-fork builtins"
  homepage "https://github.com/MenkeTechnologies/zshrs-native"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs"
  conflicts_with "zshrs-all", because: "both install zshrs"
  version "0.1.59"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.59/zshrs-native-v0.1.59-aarch64-apple-darwin.tar.gz"
      sha256 "24c38dd89b6c6f289e15593977f20e9408cece6ce6a3e68ac169fda9683bf693"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.59/zshrs-native-v0.1.59-x86_64-apple-darwin.tar.gz"
      sha256 "fe2d38b2ae10ba6ad0dda978b59e66e3ad6cc81154bad839eb63d961368b7d13"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.59/zshrs-native-v0.1.59-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5fe7a25c43e4d6b58dfe0f74fa95a7e2b7a1d74a8e143a807e6c93fb66bc1f9"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.59/zshrs-native-v0.1.59-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62baa8da947ecc06e7cfd78330db3c9c119612eaf8bf41a686ea80b9afeaa5ba"
    end
  end

  def install
    bin.install "zshrs"
  end

  test do
    assert_match "hi", shell_output("#{bin}/zshrs -c 'echo hi'")
  end

  # Static musl tarballs also published at this release:
  #   zshrs-native-v0.1.59-x86_64-unknown-linux-musl.tar.gz  sha256: 44057818db525dcb04a081e39adef677cf50dc983bf89d29c83120b7127f5582
  #   zshrs-native-v0.1.59-aarch64-unknown-linux-musl.tar.gz  sha256: f6708a0ff16fc27eac5f2d9d0f2553294e8bb2ea80b2b79eb7d6c211c56bc526
end
