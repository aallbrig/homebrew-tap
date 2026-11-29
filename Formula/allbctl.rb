class Allbctl < Formula
  desc "CLI tool for managing and inspecting your development environment"
  homepage "https://aallbrig.github.io/allbctl"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.1/allbctl-darwin-amd64.tar.gz"
      sha256 "318aaa3ef7fc52ad3f166f3ea2f829939c60fa6abf21d9a014138fba555bfdfb"

      def install
        bin.install "allbctl_darwin_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.1/allbctl-darwin-arm64.tar.gz"
      sha256 "52301a6d8a425b06cb5cdf8aa6df394033758889c98d0ab30897279b67dee0d4"

      def install
        bin.install "allbctl_darwin_arm64" => "allbctl"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.1/allbctl-linux-amd64.tar.gz"
      sha256 "83649560ce6ea8f2982d2f861b63071d61ee570090e676a8b8b09f5e7afa30f7"

      def install
        bin.install "allbctl_linux_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.1/allbctl-linux-arm64.tar.gz"
      sha256 "8c84040c4ee55db3388241d666eda23c3f8b7adfbfff7d741f84775f7f9c35e4"

      def install
        bin.install "allbctl_linux_arm64" => "allbctl"
      end
    end
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/allbctl version")
  end
end
