class Cch < Formula
  desc "Switch Claude Code accounts without re-login, keeping the conversation"
  homepage "https://github.com/campos2504/cch"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.5.3/cch-aarch64-apple-darwin.tar.gz"
      sha256 "e334233c69667bee0a1f62ac3f445359e3c6e3685237d284d0e5042f19d04dfc"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.5.3/cch-x86_64-apple-darwin.tar.gz"
      sha256 "d2200a700f7c8c9f5dffe7b4f28318aa7747ef0469a30f413df4c8aa4c72e92f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.5.3/cch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7dabd11b9cd5be10fa1f7bc0c43025383ca85b1e8e9fd5ba1d1672aed04929eb"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.5.3/cch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e50df0303bbb8623967730d932457c590ba65558fe2d84e47bf5cda7596ffa6"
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
