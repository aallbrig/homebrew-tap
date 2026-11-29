class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.6"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.6/treemand_darwin_amd64.tar.gz"
      sha256 "de9ea0fc1e793b4b3c46ebd5d0136e3ebd10073b68650f8a9f7413481de6b619"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.6/treemand_darwin_arm64.tar.gz"
      sha256 "ac4dac8f8b6a39ee15accec617e9c679be2f8ba4779dc5a9e3e33fd051ef19af"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.6/treemand_linux_amd64.tar.gz"
      sha256 "d19f57ef31142cc4f1279517524eaf03c5fb37589f8a8c01cee285fb4645ea1b"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.6/treemand_linux_arm64.tar.gz"
      sha256 "88ec54897fb7274f61dae0fdd279b8cb6438913250804df257869bc332548fbf"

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
