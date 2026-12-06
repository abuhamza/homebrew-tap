class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.8.0/omniline-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "9c99b141c223db2966355464d92d789a8a9c8c615c9d9a5a01d08e7de3279bc6"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.8.0/omniline-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "f70c1d36333d535b98c3715b1a8e321f9d8acb0971a05de848ac041f5e11746a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.8.0/omniline-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "988db3b088e4acf19741da1408812fd3f1153c60cafd1190ec3a7a812e7f6dad"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.8.0/omniline-v0.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "79c9e2b449347e620c8c1e004ed585904810b9c871e1cab7e3a819ab88835714"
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
