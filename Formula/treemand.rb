class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.32.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.32.0/treemand_darwin_amd64.tar.gz"
      sha256 "67934015a2dd37eb77fc45a8c46a949a6b9bc0b5833e84582210668d6746bd27"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.32.0/treemand_darwin_arm64.tar.gz"
      sha256 "c0e56e41bf2b8086118752b3275a12572ecaa28e5f16293274ef79833efa5862"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.32.0/treemand_linux_amd64.tar.gz"
      sha256 "2c57a9f54c72eede32a0534f82c5c8f7a7326faedd254e6e3df119b886ccd2d0"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.32.0/treemand_linux_arm64.tar.gz"
      sha256 "f6d919ba9332c91231522d6b25b17b3eeb5ce5053a93a2de699cad2614e4a46e"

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
