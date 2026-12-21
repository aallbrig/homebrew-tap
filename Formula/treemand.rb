class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.5"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.5/treemand_darwin_amd64.tar.gz"
      sha256 "03acc905772b29d3e0080810b2a25c0cbb92a19bfc0d0a314ade7b91c666604a"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.5/treemand_darwin_arm64.tar.gz"
      sha256 "5d293b9cee4c836ebe01e52aa44fa1010707398e40a1cc66daff1fddbf849784"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.5/treemand_linux_amd64.tar.gz"
      sha256 "97b30f44ce27b4f541526bd08031c95ab587161c26bbf3689a0b4268352461fd"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.5/treemand_linux_arm64.tar.gz"
      sha256 "3432d6cae4fac32aa825ac3965b616504f704266f6eb7a47099fe9a7b8b3f966"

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
