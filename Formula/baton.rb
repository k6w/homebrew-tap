class Baton < Formula
  desc "One terminal for all your coding agents, working as a team"
  homepage "https://github.com/k6w/baton"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/k6w/baton/releases/download/v0.6.0/baton-darwin-arm64.tar.gz"
      sha256 "ba0a40892c716ab58987fcac3b6a74d731a2ada60c4691d52a866b0b923e4f69"
    end
    on_intel do
      url "https://github.com/k6w/baton/releases/download/v0.6.0/baton-darwin-x64.tar.gz"
      sha256 "b1e396f4e128d966cb67904f072d4752f82b68904005273cfd390e9af357e208"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/k6w/baton/releases/download/v0.6.0/baton-linux-arm64.tar.gz"
      sha256 "dfc392d562b46d87a7ff6e12f961420a3fe48b05d1248f3daae57b32f4784934"
    end
    on_intel do
      url "https://github.com/k6w/baton/releases/download/v0.6.0/baton-linux-x64.tar.gz"
      sha256 "747f20a483cefcf4325d9d9550c701d012773f119401cfe77c4bd7d9ecea8c16"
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
