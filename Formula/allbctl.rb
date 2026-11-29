class Allbctl < Formula
  desc "CLI tool for managing and inspecting your development environment"
  homepage "https://aallbrig.github.io/allbctl"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.1/allbctl-darwin-amd64.tar.gz"
      sha256 "dba6fe4d2e039984c61ccf4102e51bbf874bc20d9c25878e33b0fe9b4e99b7c4"

      def install
        bin.install "allbctl_darwin_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.1/allbctl-darwin-arm64.tar.gz"
      sha256 "6dc0d8c7c77dab6a4669d034f98172ac16ba7687745660d522005af9b36c6ef6"

      def install
        bin.install "allbctl_darwin_arm64" => "allbctl"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.1/allbctl-linux-amd64.tar.gz"
      sha256 "f4a0bd18f4a9283b8ebf57a2aa68ac092aed349f1b8ce6e5c46d36e77cf1af7a"

      def install
        bin.install "allbctl_linux_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.1/allbctl-linux-arm64.tar.gz"
      sha256 "fa47e55a689cc764becc82ce1c4ffd6ecdc40836e3b66fdd61b7839ee2f145e9"

      def install
        bin.install "allbctl_linux_arm64" => "allbctl"
      end
    end
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/allbctl version")
  end
end
