class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.2/treemand_darwin_amd64.tar.gz"
      sha256 "b4f938187529897d7ffec7c846f84d6d24eb6fc0f4775f77ba1a89d4016913a2"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.2/treemand_darwin_arm64.tar.gz"
      sha256 "0ac2d7f21be8f0cd9c0db71a3b0a872be5e3043096abf558c84294f9ae3edc6c"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.2/treemand_linux_amd64.tar.gz"
      sha256 "dcf67dccf861ce8c30e663482e4a1c27312ea757db015642a42dce305e64bc2d"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.2/treemand_linux_arm64.tar.gz"
      sha256 "9ae2d9e89293143cb1d7f479116b5fe66537316cea6227676792bdaf6f25fee4"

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
