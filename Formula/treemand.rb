class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.5"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.5/treemand_darwin_amd64.tar.gz"
      sha256 "e1d03d421261368a97f73de758f254b7cb046d6d6578198e1d6a55b1b79fa761"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.5/treemand_darwin_arm64.tar.gz"
      sha256 "4b1ca005f00523b782bcd93dc92dc5e7095c8ee0199115bbbd5c2eaf0f8dbf7b"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.5/treemand_linux_amd64.tar.gz"
      sha256 "122ec28fbac8de3c05ffb79c7ea0ac0c41a517d67ab14201eac522817abfebb3"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.5/treemand_linux_arm64.tar.gz"
      sha256 "367a4ffa2cf0881e5edcb457d0e103702d5331e550bf78f3511f181fbb2e5683"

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
