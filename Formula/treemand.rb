class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.13"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.13/treemand_darwin_amd64.tar.gz"
      sha256 "22f8d33bbb33ea2bc16af521c7af4b886c67b1b020a48fe50df8c497c98f9506"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.13/treemand_darwin_arm64.tar.gz"
      sha256 "13a2542aaeb2ebc963351f9e6113dec5facf3b31f29581233c394f92a9fd9fc8"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.13/treemand_linux_amd64.tar.gz"
      sha256 "5cf999755e1239003225d2e37737adc3709d20b6215d6a649a84183f2c06b3d3"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.13/treemand_linux_arm64.tar.gz"
      sha256 "a6df4323d0df563f7f6525faf0d1440eb942dde9e636c965486ffb09dced244d"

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
