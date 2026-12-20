class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.18"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.18/treemand_darwin_amd64.tar.gz"
      sha256 "8c2b3c5e9c4819c75df31703cc6d165b190912b3b128742cf29ed982cfd7c133"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.18/treemand_darwin_arm64.tar.gz"
      sha256 "8ff106c073b894985e53988c37abaf5809cda0f4b8fbcaaff024d5950d77c48c"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.18/treemand_linux_amd64.tar.gz"
      sha256 "12c867c4dce36e3cd0279155d8501758a91ffc6324b94897cc17df75089c21be"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.18/treemand_linux_arm64.tar.gz"
      sha256 "23cf543416b290cd3e6b529068af22d1b58f50e09565f07284e179d6a853a0f5"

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
