class Allbctl < Formula
  desc "CLI tool for managing and inspecting your development environment"
  homepage "https://aallbrig.github.io/allbctl"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.2/allbctl-darwin-amd64.tar.gz"
      sha256 "df6b1abd5f8cc2d68291d393fc31535c8deb2962efe18d178033dc53c1ea7e52"

      def install
        bin.install "allbctl_darwin_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.2/allbctl-darwin-arm64.tar.gz"
      sha256 "ffd1d9bc5e891d33bdab9ccbcd493bb7f10c27a9a07c23468e75f25fb15e980f"

      def install
        bin.install "allbctl_darwin_arm64" => "allbctl"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.2/allbctl-linux-amd64.tar.gz"
      sha256 "32dd52eeea77e84526d972e67627f6b4e28d55d40172d36319a2b7569986ba58"

      def install
        bin.install "allbctl_linux_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.2/allbctl-linux-arm64.tar.gz"
      sha256 "156ffafd32e47daf39bea8d1efbf28c12638ea4e8353c65103f344d62ec3af00"

      def install
        bin.install "allbctl_linux_arm64" => "allbctl"
      end
    end
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/allbctl version")
  end
end
