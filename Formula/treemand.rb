class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.1/treemand_darwin_amd64.tar.gz"
      sha256 "a2f25ab8ced285203dc0e61f9869a49f7f11ffcc99517b6a51e74ab92387812a"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.1/treemand_darwin_arm64.tar.gz"
      sha256 "c71d3991b1126dfdf162c8fb59486130af8926f300ecdf6f2cf0e48f65f2a849"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.1/treemand_linux_amd64.tar.gz"
      sha256 "5caaad546503fe5bb4ac69298937666c9d02c153198d7774016bafbfca8d233d"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.1/treemand_linux_arm64.tar.gz"
      sha256 "567660bfd2cab16b565e5b05d3be052675e83f77898abaf2342ad0e1065fc7a9"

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
