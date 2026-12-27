class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.11"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.11/treemand_darwin_amd64.tar.gz"
      sha256 "141e95835817bc84e664927d9811198e6b7f287938c63790c3491447d6ea605c"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.11/treemand_darwin_arm64.tar.gz"
      sha256 "3a55c29adfb115032622952503500381f2d2f8232dff6c8ba5a48674f676a316"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.11/treemand_linux_amd64.tar.gz"
      sha256 "7f3b3c12e3d17b14ca3cb8ad0a5fc1493fb64eddca406470467128345f3f7c2a"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.11/treemand_linux_arm64.tar.gz"
      sha256 "0cd86ee891acb70c8faf34faf7f56eb1dc8df2c1221fc576b697830d5fccdce1"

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
