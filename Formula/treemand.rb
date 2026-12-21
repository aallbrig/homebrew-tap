class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.0/treemand_darwin_amd64.tar.gz"
      sha256 "3f6cd9a6fe9d92b903397e33e7a5e4621395c6f14b9eb3c8da3a61c4f4243de5"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.0/treemand_darwin_arm64.tar.gz"
      sha256 "c1631e6db5a68845d2d9a9bed0c7b5d94363046edae299c7d9a9b5a08abd7618"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.0/treemand_linux_amd64.tar.gz"
      sha256 "27fdfdc1bcdf1384c0bfb8ab3fd4d057f79354f5d49d87e48b66c136124b509f"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.0/treemand_linux_arm64.tar.gz"
      sha256 "7fa39c2c323c7a9ab3f90b3d4d0664901114afaf1acfd0763969268ac331fa96"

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
