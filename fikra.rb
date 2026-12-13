# Homebrew formula for Fikra Code. Lives in Fikra-API/homebrew-tap.
# Checksums are the real ones published next to each release asset; the
# release workflow writes them, so this file never carries :no_check.
class Fikra < Formula
  desc "Terminal coding agent with every model on one prepaid allowance"
  homepage "https://fikraapi.co.ke/fikra-code"
  version "0.4.11"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-aarch64-apple-darwin.tar.gz"
      sha256 "48596594eb198351fdb3bd22fd59db88999cdb8f7aa286735bbb3f74376ec233"
    else
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-x86_64-apple-darwin.tar.gz"
      sha256 "8aa5d9d891bb2e39b45b7ca9db1434827b6d7db3ab81c2e874d1582235cea03b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b494cb401249699fbcac386581c0e9e9018c8db2276edcc6aaae21eda9479e01"
    else
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-x86_64-unknown-linux-musl.tar.gz"
      sha256 "525cfe70275b4adac40715bf02f0e3d937c247a97f20cd847fa1b331d1371f4f"
    end
  end

  def install
    bin.install "bin/fikra"
    # Helper binaries and resources ship next to the entrypoint.
    prefix.install Dir["*"] if Dir.exist?("lib")
  end

  test do
    assert_match "fikra", shell_output("#{bin}/fikra --version")
  end
end
