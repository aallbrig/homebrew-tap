class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.24.0/treemand_darwin_amd64.tar.gz"
      sha256 "35f57ea135d4c5507c67d296a7e7bacf91ea61af106e6700c65fe63432742350"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.24.0/treemand_darwin_arm64.tar.gz"
      sha256 "d2bc30a36699c03733dcbf9aba7df7dd29a5ec36abfcbad279d79a419a0d223b"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.24.0/treemand_linux_amd64.tar.gz"
      sha256 "02e500068fd4ed5fdcb68ec451be7a1b07ed6681f4e18df8b9075eb553520a60"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.24.0/treemand_linux_arm64.tar.gz"
      sha256 "078e2ac5636556e09b08f7e6975591007b8079b83a69ce4799a5a164734f5bb7"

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
