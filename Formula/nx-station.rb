class NxStation < Formula
  desc "Keep Claude Code Remote Control servers up per folder, for phone and web"
  homepage "https://github.com/nex-ovia/nx-station"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.1.3/nx-station_0.1.3_darwin_arm64.tar.gz"
      sha256 "729f614866edd9906f4685e5bef282f755378f0d76298f086814ec8ba1262327"
    end
    on_intel do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.1.3/nx-station_0.1.3_darwin_amd64.tar.gz"
      sha256 "0428a4d6d8fde1254dd0f8bc5bbe6eac43b7d43828a1ec2873f0b9685810e0ae"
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
