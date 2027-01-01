class ZshrsAll < Formula
  desc "Full zshrs install — shell + zd client + recorder + daemon"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs and zd"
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
  #   zshrs-all-v0.13.90-x86_64-unknown-linux-musl.tar.gz  sha256: 16949a760e69629a1050282f4b351fb91a2506fe0d96b10c593a3bbd12f0e50e
  #   zshrs-all-v0.13.90-aarch64-unknown-linux-musl.tar.gz  sha256: dbd2c153f84bd47a530b7c1554bb45d876a02add42f01810065496ee62f7f233
end
