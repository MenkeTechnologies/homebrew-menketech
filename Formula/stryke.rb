class Stryke < Formula
  desc "The 2nd fastest dynamic language — parallel Perl 5 interpreter in Rust"
  homepage "https://github.com/MenkeTechnologies/strykelang"
  license "MIT"
  version "0.17.63"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/strykelang/releases/download/v0.17.63/stryke-v0.17.63-aarch64-apple-darwin.tar.gz"
      sha256 "e4ea713284673045042ded8fb60afb7e25a5cef642b09975772ea86e36c09660"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/strykelang/releases/download/v0.17.63/stryke-v0.17.63-x86_64-apple-darwin.tar.gz"
      sha256 "ca1176cb8971e64e88fd20da15a078529c55ee250cc5724a35aee59b4e0ba414"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/MenkeTechnologies/strykelang/releases/download/v0.17.63/stryke-v0.17.63-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9912ace3731069ead9da0defb23e60ae77042944f667687719359f8a2469304"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/strykelang/releases/download/v0.17.63/stryke-v0.17.63-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "21638c63797ac26c807f7fb4798821a418e7de63601dfe21af9c55d52dc715fb"
    end
  end

  def install
    bin.install "stryke"
    bin.install "st"
    bin.install "s"
  end

  test do
    assert_match "hello", shell_output("#{bin}/s -e 'print \"hello\"'")
  end
end
