class Allbctl < Formula
  desc "CLI tool for managing and inspecting your development environment"
  homepage "https://aallbrig.github.io/allbctl"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.2/allbctl-darwin-amd64.tar.gz"
      sha256 "d863b06a6dd3dbf1ea0c235a1e65523e3a2bcc0ac62af2e0b4f0ca6f0ae68ce7"

      def install
        bin.install "allbctl_darwin_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.2/allbctl-darwin-arm64.tar.gz"
      sha256 "c86e1b14c284d64489030e0f483946e6dd8c59db40bf8038be861e6b3dc778fd"

      def install
        bin.install "allbctl_darwin_arm64" => "allbctl"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.2/allbctl-linux-amd64.tar.gz"
      sha256 "8844faf95d0e9279f397ed4ccf28ada7525c6ed80e16cb6100e958f1ced8bcbc"

      def install
        bin.install "allbctl_linux_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.2/allbctl-linux-arm64.tar.gz"
      sha256 "2c08f4ff2242f911aa7696edb16827d1b7b7f62de87cf5a39906dace444c6083"

      def install
        bin.install "allbctl_linux_arm64" => "allbctl"
      end
    end
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/allbctl version")
  end
end
