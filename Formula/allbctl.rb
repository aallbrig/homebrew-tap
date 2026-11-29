class Allbctl < Formula
  desc "CLI tool for managing and inspecting your development environment"
  homepage "https://aallbrig.github.io/allbctl"
  version "0.0.42"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.42/allbctl-darwin-amd64.tar.gz"
      sha256 "37ae44e4fcac963ec5a1574003662b01e122eaf931f2f7b506aac3675d1a4a4b"

      def install
        bin.install "allbctl_darwin_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.42/allbctl-darwin-arm64.tar.gz"
      sha256 "3d7a1a032da531844c0d1e039a5ed850b1b63b3a09bb49b411a3873bc79026ca"

      def install
        bin.install "allbctl_darwin_arm64" => "allbctl"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.42/allbctl-linux-amd64.tar.gz"
      sha256 "297d55be3b3d66e11515319250f1ec561caced57ccbf234435af1ae19419c405"

      def install
        bin.install "allbctl_linux_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.0.42/allbctl-linux-arm64.tar.gz"
      sha256 "d6ff54af0437fd0ebe154b78b110341658553bce27c40dcdc7c5dd9604c0657a"

      def install
        bin.install "allbctl_linux_arm64" => "allbctl"
      end
    end
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/allbctl version")
  end
end
