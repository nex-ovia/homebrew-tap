class Coderev < Formula
  desc "Deterministic, polyglot code-standards enforcement — no server, no LLM"
  homepage "https://github.com/nex-ovia/coderev"
  license "Apache-2.0"
  version "0.30.6"

  on_macos do
    on_arm do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-darwin-arm64"
      sha256 "562e54953265bd53325d67936b9e89de5faf882953204a65faa5d04a5e42deb1"
    end
    on_intel do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-darwin-amd64"
      sha256 "a71e759734fd6dbdc6f624f24af86aab867f0debeee3c024c82d0fadb3b2ebce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-linux-arm64"
      sha256 "1ceb8db068208d7f053d5f68579cd0ddc94695d12a4c187d35d8ee4a8f4efa05"
    end
    on_intel do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-linux-amd64"
      sha256 "b294eb9d64dc9ee78a6c6157ff964557617eb3649ff91a2f6c9535f0614119ab"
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
