class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.16"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.16/treemand_darwin_amd64.tar.gz"
      sha256 "fb7fde8ae25adf093617bd0f7374c2ebb4b9bee11801a79193ec6cef39c69357"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.16/treemand_darwin_arm64.tar.gz"
      sha256 "31e7d41729232f344b6cdc838d01b29dad2e9be934979fb2438a6196f591f9f1"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.16/treemand_linux_amd64.tar.gz"
      sha256 "982f5856c83657df9ee49abf98dcf0d0a299a340066e9373d346615d51fda75f"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.16/treemand_linux_arm64.tar.gz"
      sha256 "dd98a007a07a78ac47e5c3b2417453fec52a3d8e86ec28535e7be2c53254cba6"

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
