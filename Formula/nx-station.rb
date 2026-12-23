class NxStation < Formula
  desc "Keep Claude Code Remote Control servers up per folder, for phone and web"
  homepage "https://github.com/nex-ovia/nx-station"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"
  depends_on "gitleaks"

  on_macos do
    on_arm do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.4.0/nx-station_0.4.0_darwin_arm64.tar.gz"
      sha256 "3dc81bcbb03692466d74c5a2b7af5a8153915c0cd774a6d3d7e49cda0a9126b4"
    end
    on_intel do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.4.0/nx-station_0.4.0_darwin_amd64.tar.gz"
      sha256 "784cb71b1c638b02ce580fc0f48be6a6c9d531cca0e754f01c0cf4024818d9cc"
    end
  end

  def install
    bin.install "nx-station"
  end

  def caveats
    "Needs Claude Code logged in with a claude.ai account. Then run: nx-station setup"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/nx-station version")
  end
end
