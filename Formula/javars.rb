class Javars < Formula
  desc "Compiled Java runtime on the fusevm bytecode VM + Cranelift JIT (no JVM)"
  homepage "https://github.com/MenkeTechnologies/javars"
  license "MIT"
  version "0.1.15"

  on_macos do
    on_arm do
      url "https://github.com/MenkeTechnologies/javars/releases/download/v0.1.15/javars-v0.1.15-aarch64-apple-darwin.tar.gz"
      sha256 "4d2dfe8ec2e6a44f44f3c3c212fe450319ef43f9880ede20aa388edd8491269f"
    end
    on_intel do
      url "https://github.com/MenkeTechnologies/javars/releases/download/v0.1.15/javars-v0.1.15-x86_64-apple-darwin.tar.gz"
      sha256 "94f5e4a57e61e657720309288726b5a23cc5ad17593c5c7c8cc51c25ea1dda0d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/MenkeTechnologies/javars/releases/download/v0.1.15/javars-v0.1.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82fcf68487f6bae7c911227b670206a8febf10df455be3fc1d76841e9af38ac3"
    end
    on_arm do
      url "https://github.com/MenkeTechnologies/javars/releases/download/v0.1.15/javars-v0.1.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3cca23d7db975105fb5e1908ecd73fd17acfd7cd3a272674577b30e7b1449720"
    end
  end

  def install
    bin.install "java"
  end

  test do
    (testpath/"T.java").write("class T { public static void main(String[] a) { System.out.println(6*7); } }")
    assert_match "42", shell_output("#{bin}/java #{testpath}/T.java")
  end

  # Static musl tarballs also published at this release:
  #   javars-v0.1.15-x86_64-unknown-linux-musl.tar.gz  sha256: 98c509f59220d7e184fc72ae932cad827c8938d3117d46c09280fd2eeb5d3f01
  #   javars-v0.1.15-aarch64-unknown-linux-musl.tar.gz  sha256: f331fa30d9509751f211eaa24f2b8a8eab71cbdf7b5c1ce593996d8f6cde04dc
end
