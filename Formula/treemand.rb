class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.3/treemand_darwin_amd64.tar.gz"
      sha256 "3d3e0a62ad7b8b896c86fb2b5865ca5c00ff4937269fe7b410f6a8663e2bff79"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.3/treemand_darwin_arm64.tar.gz"
      sha256 "5683cd76cde85c78638819c5bc334a804babd94bbb031014f0f98620252516dd"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.3/treemand_linux_amd64.tar.gz"
      sha256 "0989649d2b88122dead6f79ffdd514bf12674288bbb371566b9b31bec8e15dcc"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.3/treemand_linux_arm64.tar.gz"
      sha256 "ea910d05d5ed035fcb0020e1f436c6182b0155df8fa7a04323eefec362cc8388"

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
