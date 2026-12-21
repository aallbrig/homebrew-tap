class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.20"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.20/treemand_darwin_amd64.tar.gz"
      sha256 "fda7dd2f246d9ebc4d5ac5883fb178c80be3207d8f0ccad55bc9c32b2f0a111b"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.20/treemand_darwin_arm64.tar.gz"
      sha256 "fc0ebf5b06ba0f2067e099e6ad69da266d8c63a0c1fa6630bd0609bc035b498b"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.20/treemand_linux_amd64.tar.gz"
      sha256 "5afcb537f392a87775e27d3bfaa3b416c8f8514d2463a5537bb132e351d6ae30"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.20/treemand_linux_arm64.tar.gz"
      sha256 "bda873d68e935f7d39ae7b8a87fa197552c20a3b61106bdb58e8fa93346ecf1b"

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
