class ZshrsNative < Formula
  desc "Fat zshrs build with git, arb and stryke compiled in as no-fork builtins"
  homepage "https://github.com/MenkeTechnologies/zshrs-native"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs"
  conflicts_with "zshrs-all", because: "both install zshrs"
  version "0.1.56"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.56/zshrs-native-v0.1.56-aarch64-apple-darwin.tar.gz"
      sha256 "b9e91ae5dbb7b9336d2ee3bad42edfe5d4c1bf5d5f4920e58b27b1998f817a3e"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.56/zshrs-native-v0.1.56-x86_64-apple-darwin.tar.gz"
      sha256 "f0ca2e2f499610e7e446d7fc70ec762d6acc71aeeea58422c1f0fad2b53af816"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.56/zshrs-native-v0.1.56-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f49726e11c50bd51c6e3238bc02b8f38e0f0752d0681da415e2b5c4d30da87f7"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.56/zshrs-native-v0.1.56-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c580840b2de5cc71c06c504f7331a29a938a524b2a1402251fb82f96ea5ae6a2"
    end
  end

  def install
    bin.install "zshrs"
  end

  test do
    assert_match "hi", shell_output("#{bin}/zshrs -c 'echo hi'")
  end

  # Static musl tarballs also published at this release:
  #   zshrs-native-v0.1.56-x86_64-unknown-linux-musl.tar.gz  sha256: b0eeda559cadeda95da4737a16db8664c7012cfacb215f252ca5a48badc01e9b
  #   zshrs-native-v0.1.56-aarch64-unknown-linux-musl.tar.gz  sha256: 1adf970fcd7f86785a683d8043a4cc232e6c043ac3fcf0e664c923d04c7cfa3c
end
