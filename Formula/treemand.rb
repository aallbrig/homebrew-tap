class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.3/treemand_darwin_amd64.tar.gz"
      sha256 "bae5d288ff1364d290c98e6866c62587875ec732d545a40f8fb82e8a3df24b09"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.3/treemand_darwin_arm64.tar.gz"
      sha256 "abff96e5d299577a6a80dcc8e523b9639a3e81cc8f4911a22fffec9c893bc8cb"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.3/treemand_linux_amd64.tar.gz"
      sha256 "0ead0781370170f8a00f72ccbeb212e4a2c5410ad605674f88cca5f2ea04c157"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.3/treemand_linux_arm64.tar.gz"
      sha256 "43257126ac64861fe2b1e9bf55775ea960172bcde31918ae66dd6ae896cd11b3"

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
