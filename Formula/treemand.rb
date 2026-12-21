class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.6/treemand_darwin_amd64.tar.gz"
      sha256 "96f3c63046ca7e6067f142725f4fde058b7677a4161cdc422916479efcb8f608"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.6/treemand_darwin_arm64.tar.gz"
      sha256 "702dd9248f6332d41cdc99576276f165df1a5ce9cbb1186ccbda32b58aff02c2"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.6/treemand_linux_amd64.tar.gz"
      sha256 "20ecaa41bde1e92c48761e1a8ef0f72038577ab219c9291ad647cca23a9b7e95"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.6/treemand_linux_arm64.tar.gz"
      sha256 "aba4de156e18a0586dad8580c22b37205675045764b90ac23ccb3d578ad35f56"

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
