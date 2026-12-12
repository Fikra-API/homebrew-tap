# Homebrew formula for Fikra Code. Lives in Fikra-API/homebrew-tap.
# Checksums are the real ones published next to each release asset; the
# release workflow writes them, so this file never carries :no_check.
class Fikra < Formula
  desc "Terminal coding agent with every model on one prepaid allowance"
  homepage "https://fikraapi.co.ke/fikra-code"
  version "0.4.10"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-aarch64-apple-darwin.tar.gz"
      sha256 "5bbec0cca12362d0f9125752d18d35a7f9c52d0d65315bfe7e37f990b9f07e4b"
    else
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-x86_64-apple-darwin.tar.gz"
      sha256 "633c252971ac147ba717ebe86e12a1443c712f561fee991774b75280b4209a43"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f7cb371fca1ed540bd90ca647d99eacb28604eff4e951544026948b9042c7461"
    else
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e7d679f0e86ed671a3eb1fd128a5dd60aba66962e5560a918eaba8be96d8ca63"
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
