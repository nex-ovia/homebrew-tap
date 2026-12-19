class Coderev < Formula
  desc "Deterministic, polyglot code-standards enforcement — no server, no LLM"
  homepage "https://github.com/nex-ovia/coderev"
  license "Apache-2.0"
  version "0.31.0"

  on_macos do
    on_arm do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-darwin-arm64"
      sha256 "925c9a5d65c20daa107820c09c9804cf09e9617dfe754edc1c5d1182a29eb7aa"
    end
    on_intel do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-darwin-amd64"
      sha256 "560f9485960fba7e5b2fc4a9bbf4fb1fb3bc64e5857c16dd43ccb3839466d23f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-linux-arm64"
      sha256 "6a2f1c9439417cadf206009162154e5533822b20d2bf099fa4aabf4fea96f9d9"
    end
    on_intel do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-linux-amd64"
      sha256 "188eb938c6d3669af575d141670db1e073b89eacb260a38b93abeb66b21a6160"
    end
  end

  def install
    os   = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "coderev-v#{version}-#{os}-#{arch}" => "coderev"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coderev --version")
  end
end
