class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.26.0/treemand_darwin_amd64.tar.gz"
      sha256 "4e50efc00b093913e40ddaa7e39aded1f2f72589483100d9bfd81da5ab4de6c0"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.26.0/treemand_darwin_arm64.tar.gz"
      sha256 "08f368061188a5cd41f4bda21999110a6a562012c9cd1a89bed4b572e26805ca"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.26.0/treemand_linux_amd64.tar.gz"
      sha256 "fe56279904a8d3137bfb0b2905126e71864b4a0cb1a52731bb084c91aa35aa54"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.26.0/treemand_linux_arm64.tar.gz"
      sha256 "02afd4b4e280db38e0ffbe787e84beb243cd2e18c7e4c9afef9335c6804a893c"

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
