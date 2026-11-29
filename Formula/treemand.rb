class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.23.5"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.5/treemand_darwin_amd64.tar.gz"
      sha256 "4fec9ecd18de5f4adb786918cc1f71f76b8de33a56debe1acb49cb0570cd7241"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.5/treemand_darwin_arm64.tar.gz"
      sha256 "4c288ba690568b067cbacacdcd9990adf0b9e7642a42455a4020435d3d6be969"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.5/treemand_linux_amd64.tar.gz"
      sha256 "52159d7dbcccbd2554d30867532c1b95b1db36b72c75de4e513ecd70bc264f17"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.23.5/treemand_linux_arm64.tar.gz"
      sha256 "93273089e9c5c729bda36d0535761080295af848ba19a95d97f8049a2416e977"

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
