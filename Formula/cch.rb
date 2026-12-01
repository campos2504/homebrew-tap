class Cch < Formula
  desc "Switch Claude Code accounts without re-login, keeping the conversation"
  homepage "https://github.com/campos2504/cch"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.7.1/cch-aarch64-apple-darwin.tar.gz"
      sha256 "92f3c34a02aaeaa1cbed7da666f18368bc95b075dede49b3481757ca9fe2c11a"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.7.1/cch-x86_64-apple-darwin.tar.gz"
      sha256 "a86b6ed1b4822b426842b63bca1c7d4a7da410650f3d52ebf8859a850d900b4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.7.1/cch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f05b390d3da9519bd68bd35cbb785f6049fb3031d6c67574f58357bda1f8d427"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.7.1/cch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7ba1d1f96e01d18a7c5e6b9bb29666d30c82e37f39b24c41df9ddb46f47251f"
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
