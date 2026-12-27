class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.29.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.1/treemand_darwin_amd64.tar.gz"
      sha256 "91a72130ff8f22991209d986bd58f8eb4509483ab87010424b8dea6ab95eaeb8"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.1/treemand_darwin_arm64.tar.gz"
      sha256 "7aca158575f7c0243ed9a86ca5503e537599376e78170ed80f63fb8f374d8ca3"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.1/treemand_linux_amd64.tar.gz"
      sha256 "35d5207bf6c9bc1c3fe665acc347f53f38adf31249469927c4b6090f514602de"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.1/treemand_linux_arm64.tar.gz"
      sha256 "1826af3213b826fb20a61a01c4c7a40d1123a853726289f148d7b45e8546da5c"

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
