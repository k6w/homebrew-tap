class Baton < Formula
  desc "One terminal for all your coding agents, working as a team"
  homepage "https://github.com/k6w/baton"
  version "0.7.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/k6w/baton/releases/download/v0.7.1/baton-darwin-arm64.tar.gz"
      sha256 "45abbf152abdc08f73b58957e53c9904a5716b40e89de2620341d5455d65c02a"
    end
    on_intel do
      url "https://github.com/k6w/baton/releases/download/v0.7.1/baton-darwin-x64.tar.gz"
      sha256 "d8f5ee4ac973900dd9d5dfd98ed1ff259fe0fe46b43812f64bfeea13bfeca21b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/k6w/baton/releases/download/v0.7.1/baton-linux-arm64.tar.gz"
      sha256 "dbe0e6d1f00ee46a0adcd32f2d3dfbf7924a1b09a7d86240990f4fb6411f0d60"
    end
    on_intel do
      url "https://github.com/k6w/baton/releases/download/v0.7.1/baton-linux-x64.tar.gz"
      sha256 "064268890122449a8ad84fe564977c7af4ae6ece9398b12fa740d310994a0f17"
    end
  end

  def install
    bin.install "baton"
  end

  def caveats
    <<~EOS
      Baton runs the coding agents you already have (Claude Code, Codex, OpenCode, …).
      Check what it found with: baton doctor
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/baton --version")
  end
end
