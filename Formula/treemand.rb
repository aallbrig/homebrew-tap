class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.7"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.7/treemand_darwin_amd64.tar.gz"
      sha256 "d60672ae96c2f51264fa81e7044e862c20a08b2b5f94b5e87fd983feef3c0831"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.7/treemand_darwin_arm64.tar.gz"
      sha256 "03e843f27ee638fc4e5a5260275520fad669cfbcad20879aa10d1cc93dcfd84b"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.7/treemand_linux_amd64.tar.gz"
      sha256 "97ff25f6e3bf7bf0cc24006933550000d7b58de8a2c7d2ed65f51a2bdac29e92"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.7/treemand_linux_arm64.tar.gz"
      sha256 "e9bb6f5c514dfa9e74f9bdfd78ec44bcba25bf7b91863e27dd9b3a5d6f9ffd4d"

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
