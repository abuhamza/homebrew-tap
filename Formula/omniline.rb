class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.7.0/omniline-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "b6a3d01432008e420e47fafda72088f0eb0e8f42861f91c0b8ee6729c26664c5"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.7.0/omniline-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "8668cd5ad83556c56b5e57931227999f0b353e92809b72d5d1fc4678d4c8a665"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.7.0/omniline-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10f7422cb89b62571dbcf9aa911979f90ff97592a35a806720cc9b6d7b75ca2a"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.7.0/omniline-v0.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d68007e444d6283b8a5002a6a5866eb306b63dfb564b40c1366cf90e2fe4e80c"
    end
  end

  def install
    bin.install "omniline"
    bash_completion.install "completions/omniline"
    zsh_completion.install "completions/_omniline"
    fish_completion.install "completions/omniline.fish"
  end

  test do
    assert_match "omniline", shell_output("#{bin}/omniline --version")
  end
end
