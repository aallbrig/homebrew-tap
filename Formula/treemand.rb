class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.9"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.9/treemand_darwin_amd64.tar.gz"
      sha256 "ab0278317d7840c3bf3c8456d38325ba4557f7717892e0b2331edc72591aefcc"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.9/treemand_darwin_arm64.tar.gz"
      sha256 "1146e1b8cf13897ca8057aca7ee3973d0d300acde9c13e66e4616357946094dc"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.9/treemand_linux_amd64.tar.gz"
      sha256 "70d0c5ec2c39f0a51c242df7782a7cbd77cac56b26ce4e5749a1ba64ef8c9415"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.9/treemand_linux_arm64.tar.gz"
      sha256 "a4e7e955d85213c3fb33714e375765a10c8e4b8d2ceb938416701f767cf025dc"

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
