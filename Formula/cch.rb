class Cch < Formula
  desc "Switch Claude Code accounts without re-login, keeping the conversation"
  homepage "https://github.com/campos2504/cch"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.6.0/cch-aarch64-apple-darwin.tar.gz"
      sha256 "76a26e0200877b3bd08a391176b020dbc55ef9c0316201bf6881708be1910f8c"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.6.0/cch-x86_64-apple-darwin.tar.gz"
      sha256 "302f4a06ddcecf780fbc53fe678d68158eece407fddacf7df6c29e718a1868f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.6.0/cch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3dfc281aa477b339d1236c27efc245b04199ebb02fed0cfd7b69ceeb81a6e222"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.6.0/cch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a36858fba9e12af71e267173f18d0e9b20f7cf79135e94abd87fa12a27ac17bd"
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
