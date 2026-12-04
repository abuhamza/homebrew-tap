class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.5.0/omniline-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "8cd50ace1c265418a3ac5249bd610a32c4d228c8ead966b13d4d753839dc679a"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.5.0/omniline-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "28a9e3ce94ce7ea6b223aec58c81fff8bdf182b4d3a5517db4f5c188b2a2def0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.5.0/omniline-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4985791f5260919fe1f589796ea3d697aa1356ba582df6fa2aeab9c8fbd47fa8"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.5.0/omniline-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f8dce23bc05d7b5c5c3f71f9404ca821f57bd07ba590a65d347786d0ec5ead82"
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
