class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.28.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.3/treemand_darwin_amd64.tar.gz"
      sha256 "6adbe048a8a56c9f74141c46c80dcb395870268c7c155fd3f09d4e72bbc55ebb"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.3/treemand_darwin_arm64.tar.gz"
      sha256 "a90e7672a2ff0d0693c0fd4f12949203d7dc85a1c8d17a6d006b4b903b0b1805"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.3/treemand_linux_amd64.tar.gz"
      sha256 "538e3c9cd360a45258b7ccef745215539575f1c7f4573d81848ac7ef3aa28209"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.28.3/treemand_linux_arm64.tar.gz"
      sha256 "64dc4935986d2548de24aa5863785bb45ed903587559f8152bcc80d40913eb52"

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
