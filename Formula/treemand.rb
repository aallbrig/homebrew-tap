class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.9"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.9/treemand_darwin_amd64.tar.gz"
      sha256 "291103043bea3b78501a9ef388bb5d49c504b6fd48d8ef7b040ce43e1cbe60a3"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.9/treemand_darwin_arm64.tar.gz"
      sha256 "f0180eed03f609769bf9d8f5ad9a450c5ccc137c40f9c98bea74e4db99e3e524"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.9/treemand_linux_amd64.tar.gz"
      sha256 "46553a403c9f19fae792b97054aaa6fbe52ce57b7e92fd37e80df0374652d057"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.9/treemand_linux_arm64.tar.gz"
      sha256 "c6cce26d7d3dece9c4e268c46e551206907a9f66e2c5b703a0c15c9f06ca432c"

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
