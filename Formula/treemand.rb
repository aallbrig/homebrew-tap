class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.8"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.8/treemand_darwin_amd64.tar.gz"
      sha256 "5363cc3932783554eed242c456cea9e1b44b7aa693bbd0dd6ce232a3af6b91cd"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.8/treemand_darwin_arm64.tar.gz"
      sha256 "8cc051453a82edff6211506ea1d447c3178583a0d2d42d08f4aaf23443a7cb35"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.8/treemand_linux_amd64.tar.gz"
      sha256 "def13cba6951a928e2c717b3f9cb4af43583bb831292de837ca1a83d992c34af"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.8/treemand_linux_arm64.tar.gz"
      sha256 "5727e6ab234cdc2aea8bbadd7184cd8341f2866640db67e6de9364306dc3fecf"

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
