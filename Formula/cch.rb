class Cch < Formula
  desc "Switch Claude Code accounts without re-login, keeping the conversation"
  homepage "https://github.com/campos2504/conch"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/campos2504/conch/releases/download/v0.7.4/cch-aarch64-apple-darwin.tar.gz"
      sha256 "60577d8f3f3ac7f0d1b219620fa011194420fe6dca9cb1aea9457cd51c4c4a9f"
    end
    on_intel do
      url "https://github.com/campos2504/conch/releases/download/v0.7.4/cch-x86_64-apple-darwin.tar.gz"
      sha256 "5b5fb397ca563adc696d99c786b3b20d386cd80af82f41aa92e9e1069e0d3e59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/campos2504/conch/releases/download/v0.7.4/cch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b057d8cc618fa4561c00d7936115511f1c645675927a81269268ce28d93ab8f1"
    end
    on_intel do
      url "https://github.com/campos2504/conch/releases/download/v0.7.4/cch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2ec3fb490db951d858beacd17d9fb15bd971ae69c0a1b3a8e9f95c15b0ed8b5"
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
