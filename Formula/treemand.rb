class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.10"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.10/treemand_darwin_amd64.tar.gz"
      sha256 "ae871ae504da48e882d0a46617f7f7d8c8a019d297075f0da38c030ba3fe96d7"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.10/treemand_darwin_arm64.tar.gz"
      sha256 "ea825b1bf4ad108199e2f376350601f9cf007a27546c73abe145692b47b1c5aa"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.10/treemand_linux_amd64.tar.gz"
      sha256 "73beb5989b79070524a9d493c96cfd938d2d6c87816473ca9ae355a857c6abf3"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.10/treemand_linux_arm64.tar.gz"
      sha256 "468206819ae0b63cf74673089d28dfc7a15012aa7ba7d3fc0241c2d375164d66"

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
