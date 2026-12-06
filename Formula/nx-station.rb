class NxStation < Formula
  desc "Keep Claude Code Remote Control servers up per folder, startable from phone and web"
  homepage "https://github.com/nex-ovia/nx-station"
  version "0.1.0"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/nex-ovia/nx-station/releases/download/v#{version}/nx-station_#{version}_darwin_arm64.tar.gz"
      sha256 "e302fc0c619f636e419bc05c4e6ad69f0d8c4addccd0b013fa9493875de8fc63"
    end
    on_intel do
      url "https://github.com/nex-ovia/nx-station/releases/download/v#{version}/nx-station_#{version}_darwin_amd64.tar.gz"
      sha256 "8b6fd061d17bb4641a5a088a755c05263e9f7d670b159b0a496d75420ea0f78a"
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
