class NxStation < Formula
  desc "Keep Claude Code Remote Control servers up per folder, for phone and web"
  homepage "https://github.com/nex-ovia/nx-station"
  license "Apache-2.0"

  depends_on :macos
  depends_on "tmux"

  on_macos do
    on_arm do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.1.1/nx-station_0.1.1_darwin_arm64.tar.gz"
      sha256 "ad7c7b371d55b7c372b03fd77d72c1699ddf9be356361e5c4a60dcb84b4604df"
    end
    on_intel do
      url "https://github.com/nex-ovia/nx-station/releases/download/v0.1.1/nx-station_0.1.1_darwin_amd64.tar.gz"
      sha256 "c25783bf5ab3a4395068ef905bff67167941fc4bb75cc3b5150fae31de9341b9"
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
