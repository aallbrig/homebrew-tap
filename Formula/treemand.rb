class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.29.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.2/treemand_darwin_amd64.tar.gz"
      sha256 "5d8dd9e2fe2367171fe9704ae02282226fedcaaae3bf2839d9d5104dd48f0d3b"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.2/treemand_darwin_arm64.tar.gz"
      sha256 "72312554ab8106ff4f50b088d7a03ea57d4130be502672e4fc8236a79d54680a"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.2/treemand_linux_amd64.tar.gz"
      sha256 "6fd5f4f975889f5161caeab939b746c93c5de3a869a3cb29e68999fe6b8a3a5d"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.29.2/treemand_linux_arm64.tar.gz"
      sha256 "416b7e3c7d298809983f38bc159343ce6edf37e6b9545359e8cc070e0bf28cbd"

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
