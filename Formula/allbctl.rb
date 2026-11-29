class Allbctl < Formula
  desc "CLI tool for managing and inspecting your development environment"
  homepage "https://aallbrig.github.io/allbctl"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.3/allbctl-darwin-amd64.tar.gz"
      sha256 "26a34d9e31e20def43063909ca5881bfebdea99d8a69ce447e2e749f6e7032a7"

      def install
        bin.install "allbctl_darwin_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.3/allbctl-darwin-arm64.tar.gz"
      sha256 "b8fd29c4cd4f4b7f2eb3f73c94873052a87f852a0bf03216a0a675abe179d896"

      def install
        bin.install "allbctl_darwin_arm64" => "allbctl"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.3/allbctl-linux-amd64.tar.gz"
      sha256 "a0f77a7d3e3a622843f5a7acce0062b0aea8bdb41da698af6af75fe3f17e3fd2"

      def install
        bin.install "allbctl_linux_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.3/allbctl-linux-arm64.tar.gz"
      sha256 "6dc1aef843a643e9b388df47e792a9388bbc6b13fb379393179a1d492f3c5888"

      def install
        bin.install "allbctl_linux_arm64" => "allbctl"
      end
    end
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/allbctl version")
  end
end
