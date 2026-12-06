class NxStation < Formula
  desc "Keep Claude Code Remote Control servers up per folder, for phone and web"
  homepage "https://github.com/nex-ovia/nx-station"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.1.2/nx-station_0.1.2_darwin_arm64.tar.gz"
      sha256 "7644842b296a2fbca1f1eb9e7b1f721a516bd5cf10d15f6e804b0a61cc2d9ac5"
    end
    on_intel do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.1.2/nx-station_0.1.2_darwin_amd64.tar.gz"
      sha256 "6d734158601691622a9470bf395e1a90bdda3c71fa71c3e5f3664415756ee7b1"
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
