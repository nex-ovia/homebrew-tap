class Coderev < Formula
  desc "Deterministic, polyglot code-standards enforcement — no server, no LLM"
  homepage "https://github.com/nex-ovia/coderev"
  license "Apache-2.0"
  version "0.30.5"

  on_macos do
    on_arm do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-darwin-arm64"
      sha256 "5a55495c6e818c43be2beff4b1794e9e52709bbec5b38f3996f19a638b4ee1d8"
    end
    on_intel do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-darwin-amd64"
      sha256 "b062614808095e69a509c518c8e933b6a307d150b3062d61b1afca1135fc79d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-linux-arm64"
      sha256 "a2c2feb31a2b61cc9b86282d0550f295446563a53aea542f0380ea88f66a881f"
    end
    on_intel do
      url "https://github.com/nex-ovia/coderev/releases/download/v#{version}/coderev-v#{version}-linux-amd64"
      sha256 "fcea02b2fcddc6b3786b118f710b6e0df21c9876da09778e290cdb4ee675fed9"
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
