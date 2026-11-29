class Allbctl < Formula
  desc "CLI tool for managing and inspecting your development environment"
  homepage "https://aallbrig.github.io/allbctl"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.0/allbctl-darwin-amd64.tar.gz"
      sha256 "d6b1d15d400291c661b577ff4403943ff7e60ecef07ceb8c2e62f3ae2c252f7d"

      def install
        bin.install "allbctl_darwin_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.0/allbctl-darwin-arm64.tar.gz"
      sha256 "2f010066c9a1a718538a36cd84c3dc7fc387104317b80296fca7c85676e3519e"

      def install
        bin.install "allbctl_darwin_arm64" => "allbctl"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.0/allbctl-linux-amd64.tar.gz"
      sha256 "8b8b690447647c94c01d9a74ecdcf7b7eecf6654866538cae01d54000b2c112f"

      def install
        bin.install "allbctl_linux_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.1.0/allbctl-linux-arm64.tar.gz"
      sha256 "7ca565647b6d2b0e42d79dbc430af912d94aab5bb42b8fc14e7697174f6b1d95"

      def install
        bin.install "allbctl_linux_arm64" => "allbctl"
      end
    end
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/allbctl version")
  end
end
