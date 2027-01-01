class ZshrsNative < Formula
  desc "Fat zshrs build with git, arb and stryke compiled in as no-fork builtins"
  homepage "https://github.com/MenkeTechnologies/zshrs-native"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs"
  conflicts_with "zshrs-all", because: "both install zshrs"
  version "0.1.60"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.60/zshrs-native-v0.1.60-aarch64-apple-darwin.tar.gz"
      sha256 "5ba27d288e8e53ced5d8e24752526b315f7130430bc7d30abdda431253f21d60"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.60/zshrs-native-v0.1.60-x86_64-apple-darwin.tar.gz"
      sha256 "68957ac7e8dc120be8b450387976b5edfdf9d9fc9270851f8dec834ccb9c479d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.60/zshrs-native-v0.1.60-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6b02ef6897a9c1eed0045cdded68f85db605a02a4179cd98fa30595638de6730"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs-native/releases/download/v0.1.60/zshrs-native-v0.1.60-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "da146652a3332070f6c95d634e3b565853242ab0bb82300ba516b659191e912c"
    end
  end

  def install
    bin.install "zshrs"
  end

  test do
    assert_match "hi", shell_output("#{bin}/zshrs -c 'echo hi'")
  end

  # Static musl tarballs also published at this release:
  #   zshrs-native-v0.1.60-x86_64-unknown-linux-musl.tar.gz  sha256: 60c004352cc0a17b1337b745a612d59a233aef948e754f334c8ef60031ca24c8
  #   zshrs-native-v0.1.60-aarch64-unknown-linux-musl.tar.gz  sha256: 22290a26d094ef71437392c29faf53b243cd91e50cbbb823ea6806407c7fe9b7
end
