class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.3.0/omniline-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "2b276886a4d041ae1606c55505bd1ab205d9d4a0284afaf70d1750348c0fc7c5"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.3.0/omniline-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "86ecfa907e6edc0a116c6252bdc26cb97a255b55ead36237a37028b9edba93ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.3.0/omniline-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe8ca37feac284c63ed528e32ae24832ab0b4bca8a1ebff0bbb3d00dea4e6b6f"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.3.0/omniline-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d8fdefb5956cab3ae2d2b41aa9abc3ea9f169d72af631496c01eb321af674eb"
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
