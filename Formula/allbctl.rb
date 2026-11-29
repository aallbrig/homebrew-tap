class Allbctl < Formula
  desc "CLI tool for managing and inspecting your development environment"
  homepage "https://aallbrig.github.io/allbctl"
  version "0.0.43"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.43/allbctl-darwin-amd64.tar.gz"
      sha256 "207d58ea9959f47ab876234894606f5cf0e4a4597cb1cac8f5d004f04b99b928"

      def install
        bin.install "allbctl_darwin_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.43/allbctl-darwin-arm64.tar.gz"
      sha256 "219242dc50c8e77cd1c483bbee1b70b1ff0afeb03c475d127720a0bbbdb4311a"

      def install
        bin.install "allbctl_darwin_arm64" => "allbctl"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.43/allbctl-linux-amd64.tar.gz"
      sha256 "9ba6837a1e35df4141d957b1da56b87efb874d9ede30d3d3a6a400aa839ac5cd"

      def install
        bin.install "allbctl_linux_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.43/allbctl-linux-arm64.tar.gz"
      sha256 "194056444c4ff164656c5aa470f7b068ab1e18d8134284b64188b504de2ad008"

      def install
        bin.install "allbctl_linux_arm64" => "allbctl"
      end
    end
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/allbctl version")
  end
end
