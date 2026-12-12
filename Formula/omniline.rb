class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.9.0/omniline-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "8c6ff0479639084be20d7e63b2ec00194580b0e2e36e026e672ceb2028941b60"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.9.0/omniline-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "77d7b4bdcedba29572918fda7e8738ea2227d115d7cac2aeb284acf15f4ccf4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.9.0/omniline-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb09efec41a0a369c6c7211d332d0378b27cfd9473579c36c6b9b56f58b957ab"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.9.0/omniline-v0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f7dfd106e97a8f551560fe2edb7bf2c23c8bb75040bd30bee0fa4347faafdba4"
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
