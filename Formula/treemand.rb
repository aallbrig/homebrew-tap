class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.25.0/treemand_darwin_amd64.tar.gz"
      sha256 "04e0b30b1fc81d2bfdada1cc1fddbeef106c6735bd09af69ece71185cd9787b6"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.25.0/treemand_darwin_arm64.tar.gz"
      sha256 "f8eaf4bf06e7903c600664059fabb46221731c4696d75499d6c11cb4049aafb0"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.25.0/treemand_linux_amd64.tar.gz"
      sha256 "a7baa612ecdd4db3b8e382789037a62d39a7cc9b4afbf965237975ca67514b95"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.25.0/treemand_linux_arm64.tar.gz"
      sha256 "b8bfde87ba09f64ea9dd47c8d1c74e9d396bf5f1e528a5db40ce3da46feaf684"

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
