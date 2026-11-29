class Allbctl < Formula
  desc "CLI tool for managing and inspecting your development environment"
  homepage "https://aallbrig.github.io/allbctl"
  version "0.0.41"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.41/allbctl-darwin-amd64.tar.gz"
      sha256 "e2f3ed4db93a8de80b73cef764cc3c1366d8ba1c5e0bd1689ea220e50c27089d"

      def install
        bin.install "allbctl_darwin_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.41/allbctl-darwin-arm64.tar.gz"
      sha256 "2f4d764a4cee378206fd337913cce8b37397af7906a6ff8dfd13eeaa8753521d"

      def install
        bin.install "allbctl_darwin_arm64" => "allbctl"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.41/allbctl-linux-amd64.tar.gz"
      sha256 "e273123ea6493bfc1aa1bf675ba654576ae6263b97e64954f433c320d6f3ca36"

      def install
        bin.install "allbctl_linux_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.41/allbctl-linux-arm64.tar.gz"
      sha256 "1b5508de3cd93f7363f3dabda3176b06737acb2909cff3a68dfa4a162664ee05"

      def install
        bin.install "allbctl_linux_arm64" => "allbctl"
      end
    end
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/allbctl version")
  end
end
