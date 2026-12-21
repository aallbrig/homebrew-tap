class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.19"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.19/treemand_darwin_amd64.tar.gz"
      sha256 "75c7c5800d958a3c5d0b1c75dfbcb65d5ea64f7b306c9cad20cb8290296093de"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.19/treemand_darwin_arm64.tar.gz"
      sha256 "8c4c21e45a0ca7cfc0161889b1b24d9356091858a56093b5128cfc250c41f069"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.19/treemand_linux_amd64.tar.gz"
      sha256 "f0b91f69bdc80494bae0fdcf4ebed61c60246f5136cfc8c95304c17bde53993f"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.19/treemand_linux_arm64.tar.gz"
      sha256 "ba440702b217f312da81a853cd29a5ea9c43471fcbad111a25571b17103e0d2e"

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
