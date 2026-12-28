class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.31.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.31.0/treemand_darwin_amd64.tar.gz"
      sha256 "4668f6220c8480429369372082019d02f7bc823085907782345d70de7e1f138f"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.31.0/treemand_darwin_arm64.tar.gz"
      sha256 "897ff88449365ca0f1d7c46844671c90f379a47651e4a484b4e34bb494f5ce78"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.31.0/treemand_linux_amd64.tar.gz"
      sha256 "b6f36fd27ce66ed06715542e8ec9b06b2b8b8683044e5db0c2e104db76e66069"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.31.0/treemand_linux_arm64.tar.gz"
      sha256 "954966c09a999013282ea973599af3b9083123766e9a3addad5984a4da63ed9f"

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
