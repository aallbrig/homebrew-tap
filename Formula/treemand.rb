class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.29.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.3/treemand_darwin_amd64.tar.gz"
      sha256 "81035497efebaceff1143f8ce5b9958b656a9a461956b038c35d8dd4784cc7a3"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.3/treemand_darwin_arm64.tar.gz"
      sha256 "306671d5ee0e640dbf5199c2a35abc235a831d6809b2d27ec35bfa42728d2552"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.3/treemand_linux_amd64.tar.gz"
      sha256 "4454f0093fc6caf9fb852cb99e516356a09a2590fb2ce762b0af4992cb63fd13"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.3/treemand_linux_arm64.tar.gz"
      sha256 "063b6a0e6a7be528fc4143813b9be62f1488174b4fd94e7548f3541f86c32a29"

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
