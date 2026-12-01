class Zmax < Formula
  desc "Modal text editor in Rust — vim/emacs keymaps"
  homepage "https://github.com/MenkeTechnologies/zmax"
  license "MPL-2.0"
  version "0.4.81"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zmax/releases/download/v0.4.81/zmax-v0.4.81-aarch64-apple-darwin.tar.gz"
      sha256 "06b5ffed0567573b845a58f4d2c9a8299ee0d10ae5d754ef1e7a2202931886f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zmax/releases/download/v0.4.81/zmax-v0.4.81-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34f44428e56b51a27cfaccefb2ad4d36ec49d988cca581cf11a7b8c05ba47701"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zmax/releases/download/v0.4.81/zmax-v0.4.81-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5c1f99bc7f59758eeb6e1961da6aad01f8e9df4c1dd150df300aa6fc8ec14323"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"zmax"
  end

  test do
    assert_match "zmax", shell_output("#{bin}/zmax --version")
  end
end
