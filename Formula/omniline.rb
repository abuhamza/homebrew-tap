class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.6.0/omniline-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "748c7c84466ecbfe14afcac4bb4f63ebe1e2758020bc92e0ded915257e918485"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.6.0/omniline-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "23215c253168b5e608e058d47236fed5fe5e24f8fd218cd489b728ad18455e4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.6.0/omniline-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a724181934be09c76fb55496e0014a50563f92000d982a776955dea45f11a990"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.6.0/omniline-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "576be7f4b522dc00c4e22b3342ac14b1730e7a4db2476cd28b55155158be6d49"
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
