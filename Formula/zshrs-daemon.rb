class ZshrsDaemon < Formula
  desc "Daemon and zd client from zshrs — for users of other shells (bash/fish/zsh)"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  conflicts_with "zshrs-all", because: "both install zd and zshrs-daemon"
  conflicts_with "zshrs", because: "both install zd"
  version "0.13.90"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.90/zshrs-all-v0.13.90-aarch64-apple-darwin.tar.gz"
      sha256 "b88a3bb4472e840569163308b1d869a4802c59ead3b51384a78dfbe4cb25bdba"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.90/zshrs-all-v0.13.90-x86_64-apple-darwin.tar.gz"
      sha256 "93ee93a13ad1a7ce409dca56f1308d11aabd7d16c0c7c5a803f1a9777b169521"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.90/zshrs-all-v0.13.90-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7e72f0e43def9382a891c8fe768758c4ef17693db5f248e51ebe7472dba448f"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.90/zshrs-all-v0.13.90-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1dbac19471c53c3f112151be701845e4ca2100ace248378c27e3d0106f3e6eb7"
    end
  end

  def install
    bin.install "zshrs-daemon"
    bin.install "zd"
  end

  test do
    assert_match "zshrs-daemon #{version}", shell_output("#{bin}/zshrs-daemon --version")
    assert_match "zd #{version}", shell_output("#{bin}/zd --version")
  end
end
