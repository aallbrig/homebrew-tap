class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.1/treemand_darwin_amd64.tar.gz"
      sha256 "b803da6a0993ed8ea547b8d1de66487e83119e8204407a257202ff02d6eb0f52"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.1/treemand_darwin_arm64.tar.gz"
      sha256 "276e05298052d19f8928c6df43bdd7e5c9f3d29f8af54e6d113798f1eabaa44c"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.1/treemand_linux_amd64.tar.gz"
      sha256 "2182c7e1983ee5cb2664860f1f8faa451a32ccc24fa2a16e4674dc336cfe0195"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.1/treemand_linux_arm64.tar.gz"
      sha256 "8e1fdfa513cda2c1845042ce31eed81f9e54093484260e8fe36ac9bd8d598994"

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
