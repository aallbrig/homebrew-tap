class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.15"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.15/treemand_darwin_amd64.tar.gz"
      sha256 "a594940e35099f7773bbe2f8116b04741afc2354bd6034a6f826dc256872695f"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.15/treemand_darwin_arm64.tar.gz"
      sha256 "c09e5287f84a7a91c6fbd9d7e975e824b229a03acd7ba1e414cc649abc1c3089"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.15/treemand_linux_amd64.tar.gz"
      sha256 "6420392c6b05ba04acdfa116eba320dba0748e0f9e42a2748695683e93169a3e"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.15/treemand_linux_arm64.tar.gz"
      sha256 "fde7dff44187a5070df06b9871a715bd405965c8d9dc28a89d9fcda48783942f"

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
