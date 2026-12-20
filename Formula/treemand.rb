class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.10"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.10/treemand_darwin_amd64.tar.gz"
      sha256 "797b5d2059858adb8453eece05291cca392114225580e5a2ed44568065569189"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.10/treemand_darwin_arm64.tar.gz"
      sha256 "d78e337b73ad9c5fee223054284cc8e8a43d6206a4e9a6dfba1d326a6c4c6494"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.10/treemand_linux_amd64.tar.gz"
      sha256 "32636f39701856d60c46a2da6d5a32acf257a317d33254b987d00e45ffebe020"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.10/treemand_linux_arm64.tar.gz"
      sha256 "c0a4d3ed3cd44cfd4ab49edc5f65468b41959cb763d1f4e0ba99fd5e938bf665"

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
