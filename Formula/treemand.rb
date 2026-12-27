class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.10"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.10/treemand_darwin_amd64.tar.gz"
      sha256 "3e3034c1cfb40909cc16292c56467b95092a4bbc34d62fab0ee6541dc6c292ac"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.10/treemand_darwin_arm64.tar.gz"
      sha256 "9b7334733b0828c5206513f3b3708640c9597b2028c79b6189c1b637cfc1ca75"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.10/treemand_linux_amd64.tar.gz"
      sha256 "7d46a53039f3b97f99ea13910c66318e93acd76b10f03bb3a954d07752942ee5"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.10/treemand_linux_arm64.tar.gz"
      sha256 "ddd938632dcb4c7705292579d093483df8ecb6b9617d66600c6e8e355b1d2a8f"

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
