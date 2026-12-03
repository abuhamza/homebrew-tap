class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.2.1/omniline-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "e519f5a34d9af296172ae6ffaa3718f2967e3611b0ee53c5ddc87cc873e921e2"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.2.1/omniline-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "a90da704456878a60331f5f6b98ba8492beb9d22c52510a5602bfde5b631ae8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.2.1/omniline-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd126a6999757e1045e4432a4b4d5963722ea64b003e6dcddf29cb40136ae589"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.2.1/omniline-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a9505d893ac19d1f55795c5e5e70b6d8372e3be15d767904d38b60ea14c5acb8"
    end
  end

  def install
    bin.install "omniline"
  end

  test do
    assert_match "omniline", shell_output("#{bin}/omniline --version")
  end
end
