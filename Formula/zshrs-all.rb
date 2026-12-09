class ZshrsAll < Formula
  desc "Full zshrs install — shell + zd client + recorder + daemon"
  homepage "https://github.com/MenkeTechnologies/zshrs"
  license "MIT"
  conflicts_with "zshrs", because: "both install zshrs and zd"
  version "0.13.88"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.88/zshrs-all-v0.13.88-aarch64-apple-darwin.tar.gz"
      sha256 "8d6f3ee3a6d248d2ec9df4d3136f556d891f4856ae65d470d5a6d433ad9468a4"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.88/zshrs-all-v0.13.88-x86_64-apple-darwin.tar.gz"
      sha256 "7decb01c2be158647a668c3579180e4418f6e40ce4b4e78db38bd3771c8562b1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.88/zshrs-all-v0.13.88-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9383c4d4c837f6859dd75ebdf2a261e1b94a3484035dd1d85ae4a75a6e64d533"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/zshrs/releases/download/v0.13.88/zshrs-all-v0.13.88-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "af1c9ea602762d77f78584bcbe7399ec5d69d33b0a4c5e9f35a022a2df2b9bdf"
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
  #   zshrs-all-v0.13.88-x86_64-unknown-linux-musl.tar.gz  sha256: d35f9330bf7565c0cc9082250c0fa6874d29265e005f7e54537fbf5170da4250
  #   zshrs-all-v0.13.88-aarch64-unknown-linux-musl.tar.gz  sha256: 842c985ce0fc08cd5c0b957670d457b8ac2cfd8e9823023ee40e19fbda4d928f
end
