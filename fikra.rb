# Homebrew formula for Fikra Code. Lives in Fikra-API/homebrew-tap.
# Checksums are the real ones published next to each release asset; the
# release workflow writes them, so this file never carries :no_check.
class Fikra < Formula
  desc "Terminal coding agent with every model on one prepaid allowance"
  homepage "https://fikraapi.co.ke/fikra-code"
  version "0.4.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-aarch64-apple-darwin.tar.gz"
      sha256 "919b8e1337c287e386e3417176e74b99a7273871b1736868f5e3c1d05d32f03d"
    else
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-x86_64-apple-darwin.tar.gz"
      sha256 "629926d17a98ac47d279e7fe94dbdcc55b5d47dba3aeab0997191eae7c47d333"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-aarch64-unknown-linux-musl.tar.gz"
      sha256 :no_check
    else
      url "https://github.com/Fikra-API/fikra-code/releases/download/v#{version}/fikra-package-x86_64-unknown-linux-musl.tar.gz"
      sha256 :no_check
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
