class Baton < Formula
  desc "One terminal for all your coding agents, working as a team"
  homepage "https://github.com/k6w/baton"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/k6w/baton/releases/download/v0.4.0/baton-darwin-arm64.tar.gz"
      sha256 "c63416c95750a225858367f19eaf9fbee0e3db5e883220bda3fb6aebcc3b9e21"
    end
    on_intel do
      url "https://github.com/k6w/baton/releases/download/v0.4.0/baton-darwin-x64.tar.gz"
      sha256 "5cc9dfe7f915aaa63055181b22ab2959e2b57e565d2bdb3cfe4958c915d29489"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/k6w/baton/releases/download/v0.4.0/baton-linux-arm64.tar.gz"
      sha256 "36547f8ac7594b583f1f4e6d6a94e2cc032de1fc80320675eba14c112808bd0d"
    end
    on_intel do
      url "https://github.com/k6w/baton/releases/download/v0.4.0/baton-linux-x64.tar.gz"
      sha256 "d90c0c4c540341465eea913b062dadcc7c975d0cbaf5da41fa7f52e0b7d393a9"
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
