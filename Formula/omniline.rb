class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.4.0/omniline-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "fc0e1d0350fcce0ff4cce83a30defc10f718d439e9c9464897688364621d8069"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.4.0/omniline-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "671defd57c7d7a2a2f6aca657d7bf9330ff482ee92a78e5de4a7cd409cb2fc19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.4.0/omniline-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "685cc7e91d7fa47eb08c2dd0a7b93362ed478b6055bbab09845533fbf1204f35"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.4.0/omniline-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba338cf123d1e447eeb14fce7dd78872da39c153156fb2941a6bb4350317a852"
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
