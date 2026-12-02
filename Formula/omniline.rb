class Omniline < Formula
  desc "Unified Rust statusline for Claude Code, Antigravity (agy), Gemini CLI, and Codex CLI"
  homepage "https://github.com/abuhamza/omniline"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.2.0/omniline-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "422857ea70a6cfc03297b146e4ceb77e645955e35aa746e8e194d0731f271135"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.2.0/omniline-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "2e32ae325420642f25aa217a95f4cf06eb3e1a21305ada2f45da9e679c2f242e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/abuhamza/omniline/releases/download/v0.2.0/omniline-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2951abcdd1827f9399b878b468ba9e9a29bb520253f9ba5381de820ea788db42"
    end
    on_intel do
      url "https://github.com/abuhamza/omniline/releases/download/v0.2.0/omniline-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c43bd68ac163daab4bdfa1cc6073365ed0cd09e45e64605e99f087b2285b65d3"
    end
  end

  def install
    bin.install "omniline"
  end

  test do
    assert_match "omniline", shell_output("#{bin}/omniline --version")
  end
end
