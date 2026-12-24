class Baton < Formula
  desc "One terminal for all your coding agents, working as a team"
  homepage "https://github.com/k6w/baton"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/k6w/baton/releases/download/v0.7.2/baton-darwin-arm64.tar.gz"
      sha256 "f08455a01dcfce4fb9e3bbe8679fe1277da5fe2fccdd885a45f716544defeba7"
    end
    on_intel do
      url "https://github.com/k6w/baton/releases/download/v0.7.2/baton-darwin-x64.tar.gz"
      sha256 "1625f1eef456f62ed031cf6bac0d67f7c57de77ee6326e6c1d5147999a5480ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/k6w/baton/releases/download/v0.7.2/baton-linux-arm64.tar.gz"
      sha256 "edeea9fb73fba7486eddddd83036416012cc9a24ff74220fe699a535a0237c2a"
    end
    on_intel do
      url "https://github.com/k6w/baton/releases/download/v0.7.2/baton-linux-x64.tar.gz"
      sha256 "3c3b09f0eb4466d2d48ec795b340d57300d7599eff821f9e3ec12b584c68231f"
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
