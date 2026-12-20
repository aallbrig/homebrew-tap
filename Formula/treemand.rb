class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.0/treemand_darwin_amd64.tar.gz"
      sha256 "1069e4b41c30405ec059ed2c9cee72cdb7545e10624fb74436b0fd426d196699"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.0/treemand_darwin_arm64.tar.gz"
      sha256 "ba3fc2c9ed75979a5026821277e6769720de6c84ec9acfc85e2d62675676c43c"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.0/treemand_linux_amd64.tar.gz"
      sha256 "787de4678f59a82c420b09d53095a89a2e26190d18843eebb7da09c3f86dc382"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.0/treemand_linux_arm64.tar.gz"
      sha256 "ede76087e983cb38cf89166fea99094e235c6951f02f5a83c29434a661542ec8"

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
