class Cch < Formula
  desc "Switch Claude Code accounts without re-login, keeping the conversation"
  homepage "https://github.com/campos2504/cch"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.7.3/cch-aarch64-apple-darwin.tar.gz"
      sha256 "98fd2ed1756a86de46d875e77aa330e730917033426a63f72a46af6eebb20ee9"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.7.3/cch-x86_64-apple-darwin.tar.gz"
      sha256 "1d621089dcdbe2301a16d206cbe2afcd4cb1e378181c1f5ff5506bdfa9afe302"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/campos2504/cch/releases/download/v0.7.3/cch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5dd9a4c454f80acf9418f2c0a5c35cfbef11a085b0c3593a8198539e068f1a38"
    end
    on_intel do
      url "https://github.com/campos2504/cch/releases/download/v0.7.3/cch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "34f72777594cdea83c4f0a8b3fa2419c67a371481296522ad9c7d11908324102"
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
