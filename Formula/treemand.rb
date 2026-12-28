class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.29.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.4/treemand_darwin_amd64.tar.gz"
      sha256 "8f9c54038e28f54905dea3646af3f7a31ccbbfe3c69c191b3416f6f3a3c09f74"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.4/treemand_darwin_arm64.tar.gz"
      sha256 "0dc1f2d8a73551d95a8e29b1d8c36e6af5ccbc61afab5e47d41141fad74015a3"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.4/treemand_linux_amd64.tar.gz"
      sha256 "89f930b470c1a98d1ae8dc2a3bdadf303b3149148abbe4fd7ed5f9c0878b5543"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.4/treemand_linux_arm64.tar.gz"
      sha256 "b0a73f8e7ec4206146ab29e02b4b246a5f16e377865cf9601d4d7e3332c72cab"

      def install
        bin.install "treemand_linux_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/treemand version")
  end
end
