class ZshrsNative < Formula
  desc "Fat zshrs build with git, arb and stryke compiled in as no-fork builtins"
  homepage "https://github.com/MenkeTechnologies/zshrs-native"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs"
  conflicts_with "zshrs-all", because: "both install zshrs"
  version "0.1.58"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.58/zshrs-native-v0.1.58-aarch64-apple-darwin.tar.gz"
      sha256 "a9a8aec6a9e9b1f5fc182cd862cea1886be8ae12074cdb452f4c68b4afc58123"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.58/zshrs-native-v0.1.58-x86_64-apple-darwin.tar.gz"
      sha256 "a8850f48fb9b64dd8d9d9a6acf910e93a4a70fa9fa27bbfeec6536b6525da854"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.58/zshrs-native-v0.1.58-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a90923c0108e9ed1e7525fcfe52195a5ffc1404dd8cd0249d52dfc1fe424b93a"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.58/zshrs-native-v0.1.58-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "71652c58f5586ecf37d3f3a28945b04a8651e74625b6a286295f5e20b48fee95"
    end
  end

  def install
    bin.install "zshrs"
  end

  test do
    assert_match "hi", shell_output("#{bin}/zshrs -c 'echo hi'")
  end

  # Static musl tarballs also published at this release:
  #   zshrs-native-v0.1.58-x86_64-unknown-linux-musl.tar.gz  sha256: 151272088ab423b05351dfa89657fdb5ea5d1e57a46fbdf352f9e8477f8d5bc0
  #   zshrs-native-v0.1.58-aarch64-unknown-linux-musl.tar.gz  sha256: 3eca7c007a5ee882ae0c91ab5fc7ad8c353ccd12e7084c92e49ada5fc736880f
end
