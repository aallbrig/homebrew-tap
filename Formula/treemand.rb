class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.33.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.33.0/treemand_darwin_amd64.tar.gz"
      sha256 "24e7460524871423979e177a719c8b4953279d7381ab2b99aa2a9d3366ac9602"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.33.0/treemand_darwin_arm64.tar.gz"
      sha256 "4f100a37a8463d587f701be27206d4d549d046bfbedc03edfb1eb9f26ac28e68"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.33.0/treemand_linux_amd64.tar.gz"
      sha256 "6c07d4072babca441d7b8a0a386c36371522861220ec9cb290c93511d75e7b3a"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.33.0/treemand_linux_arm64.tar.gz"
      sha256 "8092791146be4f3e73a80f78a1e63ec1b42e711b5aa1f888e6fe15f7ae2fe4e4"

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
