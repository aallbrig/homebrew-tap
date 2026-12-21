class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.4"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.4/treemand_darwin_amd64.tar.gz"
      sha256 "ac6154812c0d9464718f6d9cd1678016466651e9acbebb7d15ad03303b3a2771"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.4/treemand_darwin_arm64.tar.gz"
      sha256 "456c4aff4222efdd128f68177a63dfdcc4a9972669ffba639d6bfbf95d8a0f5a"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.4/treemand_linux_amd64.tar.gz"
      sha256 "8fced50b60e1e3b379bb2be9bf19d7aa4203c7574c24fb0692d4d50b4b091c11"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.4/treemand_linux_arm64.tar.gz"
      sha256 "3b3b8b2068f57311ccb7f53843d1843d4796b2e6d3dd3a0e9437d98b10d22463"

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
