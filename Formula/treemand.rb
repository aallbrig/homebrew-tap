class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.11"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.11/treemand_darwin_amd64.tar.gz"
      sha256 "1ea18c5a388fd45a4aa5b327b075c9b0a3b94cdbc8046ca5a4513791376d0f64"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.11/treemand_darwin_arm64.tar.gz"
      sha256 "8f5b7d1fa4cc8f8e691497d583758e511a1b58cdb53a2baab060c50e66da4417"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.11/treemand_linux_amd64.tar.gz"
      sha256 "814fc8445b6744e32d2a01cbf31119792ee90849885ddab2c7aacbd9d05f55c4"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.11/treemand_linux_arm64.tar.gz"
      sha256 "548b8dc3f5e048346a72507f40e01b1802abd571e604935be8405d6fa553085b"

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
