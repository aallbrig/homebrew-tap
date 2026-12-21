class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.7/treemand_darwin_amd64.tar.gz"
      sha256 "c759c35ede23163f1820f83e35c8710b1e165c8fef439897975cbc74145e83a4"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.7/treemand_darwin_arm64.tar.gz"
      sha256 "ce749b6310f850b8cab6fe446b00b0c7565f6d7eb8fcb2557baa79f882cc03a0"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.7/treemand_linux_amd64.tar.gz"
      sha256 "49ea5d2f80521b666b1e224b850b74df3b1d94030315333a0988338066f3d5d7"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.7/treemand_linux_arm64.tar.gz"
      sha256 "d662f0522994053e68da55086d84e6e3e5cb70daa13d000940ba28d3a758be52"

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
