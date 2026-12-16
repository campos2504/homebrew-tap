class AuroraPlayer < Formula
  desc "Universal, modern and glassy music player built with Rust and GPUI"
  homepage "https://github.com/campos2504/aurora-player"
  license "MIT"

  depends_on :linux

  on_macos do
    # Not installable here (`depends_on :linux`; use the cask): these URLs only keep the
    # formula loadable on macOS.
    on_arm do
      url "https://github.com/campos2504/aurora-player/releases/download/v0.1.2/Aurora-0.1.2-Linux-aarch64.tar.gz"
      sha256 "d4957e46f173c1969c0185cf233faef0d1ddbbfd492f6ffd9772a99c14120a75"
    end
    on_intel do
      url "https://github.com/campos2504/aurora-player/releases/download/v0.1.2/Aurora-0.1.2-Linux-x86_64.tar.gz"
      sha256 "b9733f5cfadbb89a35062c598dc29e2942af4b17152cf67909e55a88ddf0daee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/campos2504/aurora-player/releases/download/v0.1.2/Aurora-0.1.2-Linux-aarch64.tar.gz"
      sha256 "d4957e46f173c1969c0185cf233faef0d1ddbbfd492f6ffd9772a99c14120a75"
    end
    on_intel do
      url "https://github.com/campos2504/aurora-player/releases/download/v0.1.2/Aurora-0.1.2-Linux-x86_64.tar.gz"
      sha256 "b9733f5cfadbb89a35062c598dc29e2942af4b17152cf67909e55a88ddf0daee"
    end
  end

  def install
    bin.install "aurora-player"
    (share/"applications").install "aurora-player.desktop"
    (share/"icons").install "icons/hicolor"
  end

  def caveats
    <<~EOS
      On macOS, install the app with:
        brew install --cask campos2504/tap/aurora-player

      Aurora uses the system's audio and graphics libraries (ALSA, Vulkan, Wayland/X11).
      On Debian/Ubuntu: sudo apt install libasound2 libvulkan1 libwayland-client0 libxkbcommon-x11-0

      To show Aurora in your desktop's app menu, make sure
        #{HOMEBREW_PREFIX}/share
      is in XDG_DATA_DIRS (e.g. in ~/.profile):
        export XDG_DATA_DIRS="#{HOMEBREW_PREFIX}/share:${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"
    EOS
  end

  test do
    assert_predicate bin/"aurora-player", :executable?
    assert_path_exists share/"applications/aurora-player.desktop"
    assert_path_exists share/"icons/hicolor/256x256/apps/aurora-player.png"
  end
end
