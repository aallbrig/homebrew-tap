class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.13"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.13/treemand_darwin_amd64.tar.gz"
      sha256 "93dd6483b669dae637fbd1bde6dbe6cb1f9dfb43289a56f655adaaa737bd9773"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.13/treemand_darwin_arm64.tar.gz"
      sha256 "e11826b6b3989409d818862fe91a195c9f73f099852b0dae076fdc7b9d76d4b7"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.13/treemand_linux_amd64.tar.gz"
      sha256 "f2030a7638d927767428bdc35a83976e8e8f05f845c06de1cd4fd0a96d742089"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.13/treemand_linux_arm64.tar.gz"
      sha256 "835dd983b1d0e6c774a8e8a089e51658e3d14e83fcc77f204155b8b402078dcd"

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
