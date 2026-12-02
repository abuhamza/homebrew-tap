class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.1.0/omniline-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "9018a6d5266c9ad35d9500b91e63aa8ea52a219c84c13dfb7022004153d19cd2"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.1.0/omniline-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "e7de134d3d49b393a3d58a07c7f37a476856b916258597401c4533d59e50203a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.1.0/omniline-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bdd8cbe98a3c2e7dc0e99f93a7c1f6310ffee01001908d60e3fcd21443de73c7"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.1.0/omniline-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "729d38f47722f8ffc0d1fc30f25e8b83d845fb54c5c2225ada867d7e7f123542"
    end
  end

  def install
    bin.install "omniline"
  end

  test do
    assert_match "omniline", shell_output("#{bin}/omniline --version")
  end
end
