class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.17"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.17/treemand_darwin_amd64.tar.gz"
      sha256 "9316241ffcbeb189eb4cc7ef5a48590dedc4fa7d4f2d9531c51916880662afde"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.17/treemand_darwin_arm64.tar.gz"
      sha256 "4a53e605e4c61fd14b00f274247369faeaa24d53d5994214a78678fd4943a631"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.17/treemand_linux_amd64.tar.gz"
      sha256 "07bf93f4df223ad83178373ef7c6bbda1446f98bc6d02b294c8542d58e2ce14e"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.17/treemand_linux_arm64.tar.gz"
      sha256 "ec82b5abfb8e49269c821ad03e7f6ff762251a3e40c423937d2e97eb6b3313bb"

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
