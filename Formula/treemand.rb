class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.8"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.8/treemand_darwin_amd64.tar.gz"
      sha256 "696d29fce33b9946c25d703c2e3d82adb0b8e5943910d9f787b889b65d4d5da1"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.8/treemand_darwin_arm64.tar.gz"
      sha256 "9d304dc69c36eb21d3789c9197a02bd7f585bd5ab7ed329fb186781c6750dbe4"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.8/treemand_linux_amd64.tar.gz"
      sha256 "a3f1ce509c61a9106a76400e11c1edf693c97ce56a4c191dd150324a969bd70c"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.8/treemand_linux_arm64.tar.gz"
      sha256 "f29b53e2fe2751bd45c07d18ba0c672390c54c34b7ac12c1972a04f8383b012d"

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
