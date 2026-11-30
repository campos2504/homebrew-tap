class Cch < Formula
  desc "Switch Claude Code accounts without re-login, keeping the conversation"
  homepage "https://github.com/campos2504/cch"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.6.1/cch-aarch64-apple-darwin.tar.gz"
      sha256 "9c8e9e38d3f609bdcc103a5b5ffa33c728e1e60a8359b789f806136aa7a2a566"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.6.1/cch-x86_64-apple-darwin.tar.gz"
      sha256 "23d5a110c514846c15d1ce1bd0415971ca94be4681b069de8f631ae4df2f84f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.6.1/cch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d53b2cc39ca048327934a5029856a87656ffc36c7ed033678e55ed79d907c786"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.6.1/cch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d16f9bf5e1669f001f98ca2849ad8a865c9768c17982769c249fba8ec08d76d3"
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
