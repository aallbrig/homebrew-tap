class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.30.0/treemand_darwin_amd64.tar.gz"
      sha256 "d0e14d61f100536c2dd79ae09a66f3dac8c95afc23d373971b39af7d315e8591"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.30.0/treemand_darwin_arm64.tar.gz"
      sha256 "44f5717b69ccfbad1b935fd73db3c978ac81af813bc111566f1581eb91b6c13a"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.30.0/treemand_linux_amd64.tar.gz"
      sha256 "7cddfa83e939a0678d7e981d79aac35865bcbc3b9852cd3bf6cd67c6d2afb2c8"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.30.0/treemand_linux_arm64.tar.gz"
      sha256 "6e4742149f91fda8448f8f7aa2caaec8a53129e738c1c49d551fe68cb2d7870b"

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
