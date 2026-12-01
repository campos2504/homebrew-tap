class Cch < Formula
  desc "Switch Claude Code accounts without re-login, keeping the conversation"
  homepage "https://github.com/campos2504/cch"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.7.2/cch-aarch64-apple-darwin.tar.gz"
      sha256 "59af3dc5f7200abbd228632585684bd8e939e12e80019b0f7d454cf11f596fad"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.7.2/cch-x86_64-apple-darwin.tar.gz"
      sha256 "865ce33308e7bd680787f51f93a03fa9cdead72eaa53154a6c621d2c3251210e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.7.2/cch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6b69486679d2e7b81079d914dc81e9a6b9c0b6ff78f6192cba48c4a9f7e7e57e"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.7.2/cch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5279ae985625436cd2120104cfa6a36f43db38d2a1988d03805d70b7df3377f7"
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
