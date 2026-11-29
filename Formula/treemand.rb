class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.4/treemand_darwin_amd64.tar.gz"
      sha256 "fa59b2367b4675089d8ad620d0aef4c0be97130ddc4f91f5060192cc50887f3f"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.4/treemand_darwin_arm64.tar.gz"
      sha256 "840c10aec0e1fcfbe4b32f097c9a7ef3af979ce21423db7e081075b1007ed814"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.4/treemand_linux_amd64.tar.gz"
      sha256 "c9aaa327ea0fff635369b0ae89b981f6b2aaf7b6cf9dc0e9487c5240546d1eb7"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.4/treemand_linux_arm64.tar.gz"
      sha256 "9bc4296f6f652e22194518a91709d96563a71a1987b6fa2cef32aeb081c626ee"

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
