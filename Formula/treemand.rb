class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.12"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.12/treemand_darwin_amd64.tar.gz"
      sha256 "42527d3a215d07b8e1a0771d9ef14908c224e8d3ea371f06f85f0c7b6dd909f1"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.12/treemand_darwin_arm64.tar.gz"
      sha256 "51dbcc77b74bedb4463f514e625ce1929ededce21ded41f367b120ce3ba9799a"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.12/treemand_linux_amd64.tar.gz"
      sha256 "f81e876afb23c9026981feb468c0853e9f890360d5636a066e486e673969b810"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.12/treemand_linux_arm64.tar.gz"
      sha256 "68999f757ab6829cac4e7fbb4926d151c9a74c7ebf18f605aa24b8dfd78bc4e1"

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
