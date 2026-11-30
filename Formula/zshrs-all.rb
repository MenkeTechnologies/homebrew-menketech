class ZshrsAll < Formula
  desc "Full zshrs install — shell + zd client + recorder + daemon"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs and zd"
  version "0.13.86"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.86/zshrs-all-v0.13.86-aarch64-apple-darwin.tar.gz"
      sha256 "48c338ca963a784942f9f7e407f6ef6aa4c777f079019e671cd2283ed7524c88"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.86/zshrs-all-v0.13.86-x86_64-apple-darwin.tar.gz"
      sha256 "459b41e6576bc52d394ead240212dc66c7021b093fb9159699f71dbcc4dc3f37"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.86/zshrs-all-v0.13.86-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b75e1f73f74584e8d78f6b1359d68fc00fa59ab810d71a5020bc403b89315056"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.86/zshrs-all-v0.13.86-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "80cbcacedbc211c209157403c034045c2a342516d40f3222b292832b41a414b3"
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
    assert_predicate bin/"zshrs-recorder", :exist?
    assert_predicate bin/"zshrs-daemon", :exist?
  end

  # Static musl tarballs also published at this release:
  #   zshrs-all-v0.13.86-x86_64-unknown-linux-musl.tar.gz  sha256: c25e347f4854845ade852565f7b2145eb6fee83f98880064d3826881b09b8364
  #   zshrs-all-v0.13.86-aarch64-unknown-linux-musl.tar.gz  sha256: c938944e547edd5643eed073df0fca67fd4db0146e35eb67a00b0bb8a820c667
end
