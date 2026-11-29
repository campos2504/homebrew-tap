class Cch < Formula
  desc "Switch Claude Code accounts without logging in again, keeping the same conversation"
  homepage "https://github.com/campos2504/cch"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.5.2/cch-aarch64-apple-darwin.tar.gz"
      sha256 "f95555014a5df84f0890c2821d7d2e47eb87968437d06cbd931da13bb37ef3fa"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.5.2/cch-x86_64-apple-darwin.tar.gz"
      sha256 "0dca831bfdc58336804834804a67a77bc6dcc8d02fe7ab6833f89d76c3fb6fcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.5.2/cch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8474bca75352ab823effb6def9abee51ff7b870590c64972b84850ea45e7ebf0"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.5.2/cch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "74c4de0fd96dea7afe6d66c0644e1ff5b761226138d7b075374026e5a97d9837"
    end
  end

  def install
    bin.install "cch"
    generate_completions_from_executable(bin/"cch", "completion")
  end

  def caveats
    <<~EOS
      cch needs Claude Code (`claude`) on your PATH.
      Register your accounts with:
        cch add 1
      Note: on macOS, Claude Code keeps logins in the Keychain, which cch does not read yet.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cch --version")
  end
end
