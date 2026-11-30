class ZshrsDaemon < Formula
  desc "Daemon and zd client from zshrs — for users of other shells (bash/fish/zsh)"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  conflicts_with "zshrs-all", because: "both install zd and zshrs-daemon"
  conflicts_with "zshrs", because: "both install zd"
  version "0.13.87"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.87/zshrs-all-v0.13.87-aarch64-apple-darwin.tar.gz"
      sha256 "c352efd413425da22b9b621df600dfb07b23a02accac13b36305218b6d127845"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.87/zshrs-all-v0.13.87-x86_64-apple-darwin.tar.gz"
      sha256 "bbb1b9af0ef408576e710ba0d2cba2e6dbe408f311792630906360fada27dee8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.87/zshrs-all-v0.13.87-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd16ea1ee8f1f52b9c8627eb842d32193ad01d96d16f8adbba4aea3bbede49c1"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.87/zshrs-all-v0.13.87-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c2a70af57df19744ca03cc750ffbea278199cd827b77b50649274a3a63d3079"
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
