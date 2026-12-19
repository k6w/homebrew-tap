class Baton < Formula
  desc "One terminal for all your coding agents, working as a team"
  homepage "https://github.com/k6w/baton"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/k6w/baton/releases/download/v0.6.1/baton-darwin-arm64.tar.gz"
      sha256 "49bd5e898ed2652886aa33de03a527e2d3b2aae7bf1e5d8eee5958c44d9bb295"
    end
    on_intel do
      url "https://github.com/k6w/baton/releases/download/v0.6.1/baton-darwin-x64.tar.gz"
      sha256 "5dc07a1a5748cfac6573a7bf236e5378859e222216d5f7d1e9b0282655351910"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/k6w/baton/releases/download/v0.6.1/baton-linux-arm64.tar.gz"
      sha256 "66406455fb5aa91637b289784e90adb4b6d2efa6e98c84acf5563deb86896b65"
    end
    on_intel do
      url "https://github.com/k6w/baton/releases/download/v0.6.1/baton-linux-x64.tar.gz"
      sha256 "29602948adda7531588a84aa0c61fc3e529a712e6a131b0be8d0094e2c1e87b9"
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
