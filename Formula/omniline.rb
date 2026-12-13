class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.9.1/omniline-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "7c9ae466a55e73253216cf636f420d0c0f90c7f47c7b3071546ff3acce81746d"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.9.1/omniline-v0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "a8a537cbe15aa3a32fc1fa046f2a8cefc9a0bf3f3b940c9075323bd5dcb49796"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.9.1/omniline-v0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3dc300355e035aace033acacf37592af0f54e82286890d2c3452bb06b54ee6d6"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.9.1/omniline-v0.9.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "95292ef864ee7bf2a61c179a232a5a1ac297f70c8ec5ec24fafa24bdc04465c5"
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
