class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.14"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.14/treemand_darwin_amd64.tar.gz"
      sha256 "b04bb1d57f58de1ebbedf5781582c208324531bdf4fa286efc20a1a7794fa6a5"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.14/treemand_darwin_arm64.tar.gz"
      sha256 "42113a484bb8caf45cdfa9b53d3bec89db338d08c26f59f5fae2899bd5882911"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.14/treemand_linux_amd64.tar.gz"
      sha256 "0486016e535f4c42b622826de5149f2b23608f4b45e89b8403a9daef2a8d0d1e"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.14/treemand_linux_arm64.tar.gz"
      sha256 "72f2dd1f608ebe61589caeba055b67920173924fd95d6d723b94d7b6f3867d39"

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
