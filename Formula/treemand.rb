class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.9"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.9/treemand_darwin_amd64.tar.gz"
      sha256 "9489d79cf7a990ec1185cbbe0c0244e0eccc1d4994d935aa13c03dbd29c84744"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.9/treemand_darwin_arm64.tar.gz"
      sha256 "127f633c8dc48fd0c7f838550091245f1d3ccff30e60bd0d86d830f74aaaad04"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.9/treemand_linux_amd64.tar.gz"
      sha256 "b51133f9a959f8c8cb624e3cab736e8fad84935bf338f8b2e13d4321e8b0dd1f"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.9/treemand_linux_arm64.tar.gz"
      sha256 "6397e2123ade7ad6fd5e086b39522787c92fb9b08cc81377256db48b9348e7d6"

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
