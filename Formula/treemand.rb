class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.11"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.11/treemand_darwin_amd64.tar.gz"
      sha256 "62525580d6befba3fbbdb1009537fbfc1d3558379843b273b74cad0229aff856"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.11/treemand_darwin_arm64.tar.gz"
      sha256 "d2a346187c474f8fe8b29ea56a45840d200a175ce3e3400304a506e877858c77"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.11/treemand_linux_amd64.tar.gz"
      sha256 "2c0f58f8c054232f352dbdcac6e7dd3279fb1c78192c99536aff37ea54dc2710"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.11/treemand_linux_arm64.tar.gz"
      sha256 "c6d9f4fd0a414f1dab4cc25a91b179f32f83afa1a30160a2e5fb97e588aceb51"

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
