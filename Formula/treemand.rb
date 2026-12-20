class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.4/treemand_darwin_amd64.tar.gz"
      sha256 "8953a58347af45c4bff6eac96fe3313c4f41a5b3930deded3b7059c942e149e3"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.4/treemand_darwin_arm64.tar.gz"
      sha256 "b763a61248a255fa43265ea9b947ad75d8ff1565ca9b68093cd3671352704ad4"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.4/treemand_linux_amd64.tar.gz"
      sha256 "ed5a4ebeadd64ad2a553786546cf1e5b35077626954f00a31611a10fac3aac39"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.4/treemand_linux_arm64.tar.gz"
      sha256 "08366a98031979fa8d6716b4ab2e8114d6ede92bb45b0cd62545afff6c9545dc"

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
