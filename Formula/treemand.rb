class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.8"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.8/treemand_darwin_amd64.tar.gz"
      sha256 "e0d039df788d164e73b2755285fe294be0fddf20546837fb9942756d8c2a12f4"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.8/treemand_darwin_arm64.tar.gz"
      sha256 "c715600b631754f244d34d3f24969e67ed810e3172fd0c296387530fe0942744"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.8/treemand_linux_amd64.tar.gz"
      sha256 "0abb4d280a52d1f8b7a5a082cd6cd07e173bcd0509d2dbe76959eb8ca2f56e4e"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.8/treemand_linux_arm64.tar.gz"
      sha256 "f79660997ad43f1b43361b5e200e161b4ea12a605a58ba427c1841e08ebb5a27"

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
