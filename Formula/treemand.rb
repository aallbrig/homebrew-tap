class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.6/treemand_darwin_amd64.tar.gz"
      sha256 "43608a95d876dc38317f7e5ee5f23831c1671d526f4e1c8b002dfc374e1e6d90"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.6/treemand_darwin_arm64.tar.gz"
      sha256 "a1613c326e043c0a994ded726067b60f188456e1dd88233f258d4a3498ef06cb"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.6/treemand_linux_amd64.tar.gz"
      sha256 "bbb318f9508989d31cbdd0a490ae540430e9192e841638036252f49fa22a5cb5"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.6/treemand_linux_arm64.tar.gz"
      sha256 "0bead375f214c4829f335e2d18d5613111fb7e846ee2a1df625c5a93ce4da67d"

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
