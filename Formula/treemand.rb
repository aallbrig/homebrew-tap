class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.0/treemand_darwin_amd64.tar.gz"
      sha256 "574d34d569767fb1422cca126d854b57583aa6013790db3c6851452f49d48eee"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.0/treemand_darwin_arm64.tar.gz"
      sha256 "7912a0d44a78546710778d2eb1f3338dc1152585a4db3e46b347f2fb36268f4f"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.0/treemand_linux_amd64.tar.gz"
      sha256 "778d083ccb5816b31ef2d5164c97bef2084ae3f27ef2faff19fc500c5bdc4ef8"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.0/treemand_linux_arm64.tar.gz"
      sha256 "ffdbefc7a324088ab298dae36e7dd333e92c814898e1214b4ce202d1b5532fd7"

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
