class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.7/treemand_darwin_amd64.tar.gz"
      sha256 "08ca7f1d88c0bf0bac8dd7e639b44d981e0f1604d1d22a7f5a778f25334c6c17"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.7/treemand_darwin_arm64.tar.gz"
      sha256 "d5388c067d613e45683b76c3d1d0bcd70ac2bcbbb0c37bc59efe0b6002ba2b4a"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.7/treemand_linux_amd64.tar.gz"
      sha256 "d4b051a73ec42c2eb6cd978f346deb8dfc29716e7394abffcf79e803068020d1"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.7/treemand_linux_arm64.tar.gz"
      sha256 "a5935034a4e9b23d07111dd737441648be2b56e22f31c30d115ac1ba1883111b"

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
