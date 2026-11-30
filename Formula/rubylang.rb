class Rubylang < Formula
  desc "Compiled Ruby runtime on the fusevm bytecode VM + Cranelift JIT"
  homepage "https://github.com/MenkeTechnologies/rubylang"
  license "MIT"
  version "0.1.19"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.19/rubylang-v0.1.19-aarch64-apple-darwin.tar.gz"
      sha256 "c325b74a52327bbd028b15187e183bd3f8366ee1c7a40a9e5165be722ce8d947"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.19/rubylang-v0.1.19-x86_64-apple-darwin.tar.gz"
      sha256 "12d5e6db8feb650ebd7523f4700f0c976cfe5b7beae37804e64d21e8b380469b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.19/rubylang-v0.1.19-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "638ab5b814945ec32b57d52d133a9fc555397d62bb379137cac67fdcdf9e1b49"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/rubylang/releases/download/v0.1.19/rubylang-v0.1.19-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab36fc19fe4b96ee470ce6c2e572b7e4dfff4d27c343c7e3877f4540d78bb719"
    end
  end

  def install
    bin.install "ruby"
  end

  test do
    assert_match "42", shell_output("#{bin}/ruby -e 'puts 6*7'")
  end
end
