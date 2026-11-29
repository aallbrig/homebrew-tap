class Allbctl < Formula
  desc "CLI tool for managing and inspecting your development environment"
  homepage "https://aallbrig.github.io/allbctl"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.0/allbctl-darwin-amd64.tar.gz"
      sha256 "a4ebd1cd35e6569c185304ef6b252c104abc3169d07ddd4056c615fb7dbe4b17"

      def install
        bin.install "allbctl_darwin_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.0/allbctl-darwin-arm64.tar.gz"
      sha256 "98ea448f49c754ad62aaec8dbfb17730f7f13502e9ae38f50ad32369bfdeb0d5"

      def install
        bin.install "allbctl_darwin_arm64" => "allbctl"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.0/allbctl-linux-amd64.tar.gz"
      sha256 "dd7171de1055dfab8c85e66c6b713d3ff711a4747219eafd815fda25751fedcc"

      def install
        bin.install "allbctl_linux_amd64" => "allbctl"
      end
    end
    on_arm do
      url "https://github.com/aallbrig/allbctl/releases/download/v0.2.0/allbctl-linux-arm64.tar.gz"
      sha256 "6b7d5866b4eb0fcb0e2a09cf4f32049e40ae0ec1e1c11aebec692481ce5f5eb5"

      def install
        bin.install "allbctl_linux_arm64" => "allbctl"
      end
    end
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/allbctl version")
  end
end
