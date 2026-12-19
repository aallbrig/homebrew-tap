class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.12"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.12/treemand_darwin_amd64.tar.gz"
      sha256 "00ca23160de84d5a453b7cd2aaae8d1524e16919a2c455166c3b48f7d7127515"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.12/treemand_darwin_arm64.tar.gz"
      sha256 "cc47cdc578690dd38e9d9706edf0ee2ca3a9504d22cfe58f66b09ad4b98c8bc0"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.12/treemand_linux_amd64.tar.gz"
      sha256 "dba5f4545514c4a4e4eb18611891a2a8a1205b2696ca659510bbe4586fcbb6be"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.12/treemand_linux_arm64.tar.gz"
      sha256 "3201fafe0047013dba2f57a6c4ff3cefeb094096d217cf8d794d11b091c3476f"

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
