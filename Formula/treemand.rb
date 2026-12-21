class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.2/treemand_darwin_amd64.tar.gz"
      sha256 "8d718c33debb54b946887dbfc470cdc6d46b0bee6e6f13e966467a503e3e0bc7"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.2/treemand_darwin_arm64.tar.gz"
      sha256 "66a05065ac42daab67fa4ea5dc0ebdeaed27cc2c4c2c0e73ed3e9eaddf4d805f"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.2/treemand_linux_amd64.tar.gz"
      sha256 "cf60b267901202a23fa1dfea06b0af6f997c9ea9d24e35fc90da54ce899b0164"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.2/treemand_linux_arm64.tar.gz"
      sha256 "70ac4a19ba2518684786a6bc9fac082977e6889beff28363f75d23b0d721c576"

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
