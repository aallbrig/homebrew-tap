class Treemand < Formula
  desc "Visualize and interact with any CLI tool's command hierarchy as a tree"
  homepage "https://treemand.dev"
  version "0.27.12"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.12/treemand_darwin_amd64.tar.gz"
      sha256 "db98e95a6760f48a88708b9e93f57e156c5035379bc1cc2b2e9ce885cc90163a"

      def install
        bin.install "treemand_darwin_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.12/treemand_darwin_arm64.tar.gz"
      sha256 "46689e2e85ee0d72f492f0fead09cc7e3b9bb344ceafe694468c2469163277f8"

      def install
        bin.install "treemand_darwin_arm64" => "treemand"
        man1.install "treemand.1"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.12/treemand_linux_amd64.tar.gz"
      sha256 "96116f4d4722a6fa45d646a4a676cf2a05f8a40b18dad8f20fc0b492d859ffdb"

      def install
        bin.install "treemand_linux_amd64" => "treemand"
        man1.install "treemand.1"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/treemand/releases/download/v0.27.12/treemand_linux_arm64.tar.gz"
      sha256 "c5a4072b78edc067a0a9849bd4bb1eeb5ec3660c04a3c7eaf88287547a68a6c8"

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
