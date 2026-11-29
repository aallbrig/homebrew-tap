class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.2/treemand_darwin_amd64.tar.gz"
      sha256 "e12aeffecc05c1865600e6e4a1d106a65a80d81bb38584ac3b656885bd22eead"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.2/treemand_darwin_arm64.tar.gz"
      sha256 "c236d250d46e8297171a58c371616f1f261e977a691f8dda7bb09b0ee29f91af"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.2/treemand_linux_amd64.tar.gz"
      sha256 "d0e2ceabeeec7c40fc930de84051c9b93a485147895d6220b9d449add12f91b6"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.2/treemand_linux_arm64.tar.gz"
      sha256 "a3bdb53f13d7b8e26e38e85f97bdcbde6757d55eaf8ac945d4a7017ea63beaf0"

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
