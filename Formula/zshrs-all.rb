class ZshrsAll < Formula
  desc "Full zshrs install — shell + zd client + recorder + daemon"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs and zd"
  version "0.13.89"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.89/zshrs-all-v0.13.89-aarch64-apple-darwin.tar.gz"
      sha256 "bb14ca452b76a8a57d129d39700fa93b0dd0be970eac5ab33db916c33058f294"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.89/zshrs-all-v0.13.89-x86_64-apple-darwin.tar.gz"
      sha256 "471ce43a71d44cc8e63a00de6ad2f63cf1b88d1593c36c77fcd5a7bd72c050de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.89/zshrs-all-v0.13.89-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec71e0fd9f321e40b8b57522c420f2a81ecc53ae0ec83eadc41a74be31eaadb3"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.89/zshrs-all-v0.13.89-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "037328624ff99d8f7972b6050eb23156094e55a806aab09b1a311e4954115ac3"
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
  #   zshrs-all-v0.13.89-x86_64-unknown-linux-musl.tar.gz  sha256: 5fd735771684545635e930394492deef1403673ae5aa8615f59024778f406ab4
  #   zshrs-all-v0.13.89-aarch64-unknown-linux-musl.tar.gz  sha256: b075535423286304e70e35ae8c1e8c89a4d736eefee55ad06dd9c142069f3e28
end
