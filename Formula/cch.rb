class Cch < Formula
  desc "Switch Claude Code accounts without re-login, keeping the conversation"
  homepage "https://github.com/campos2504/conch"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/campos2504/conch/releases/download/v0.8.0/cch-aarch64-apple-darwin.tar.gz"
      sha256 "9d92f297e3e837e0caf0008672cff38b8997f949a0a317831d7a18ba2543ecd1"
    end
    on_intel do
      url "https://github.com/campos2504/conch/releases/download/v0.8.0/cch-x86_64-apple-darwin.tar.gz"
      sha256 "5191891d85e6546b3f96ff4d88806e0059feddfd1d0aff4a85eb333273e49a3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/campos2504/conch/releases/download/v0.8.0/cch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30510efbc8111fc9271de1e8cf55bdd22ce7030e037d17d5ec4f120ee824621d"
    end
    on_intel do
      url "https://github.com/campos2504/conch/releases/download/v0.8.0/cch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f439157d9e2617080fe86b42f3be8f230dc3d786e1b0ccc540b29414d53179a"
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
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cch --version")
  end
end
