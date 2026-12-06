class NxStation < Formula
  desc "Keep Claude Code Remote Control servers up per folder, for phone and web"
  homepage "https://github.com/nex-ovia/nx-station"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"
  depends_on "gitleaks"

  on_macos do
    on_arm do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.2.0/nx-station_0.2.0_darwin_arm64.tar.gz"
      sha256 "ea48680d230a31f9c72b5014344da0305beaf2a4547f65779ae35c102029fbe4"
    end
    on_intel do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.2.0/nx-station_0.2.0_darwin_amd64.tar.gz"
      sha256 "3684ec78b72a0ce8d66cd9ef28e3ebd92e014da42dabc1350adb85789b46a694"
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
