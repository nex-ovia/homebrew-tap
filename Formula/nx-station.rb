class NxStation < Formula
  desc "Keep Claude Code Remote Control servers up per folder, for phone and web"
  homepage "https://github.com/nex-ovia/nx-station"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.1.4/nx-station_0.1.4_darwin_arm64.tar.gz"
      sha256 "cf45afe9887ccac1c8b4bfb36a67c0537ba7e0cfaf8a53846a646183450b7877"
    end
    on_intel do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.1.4/nx-station_0.1.4_darwin_amd64.tar.gz"
      sha256 "74531178c00e20e29ee3fb69f13f753d96d6c086354057018d03c65579829928"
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
