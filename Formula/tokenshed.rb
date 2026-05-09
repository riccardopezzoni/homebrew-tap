class Tokenshed < Formula
  desc "Local context condenser for coding agents"
  homepage "https://github.com/riccardopezzoni/tokenshed"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/riccardopezzoni/tokenshed/releases/download/v1.0.0/tokenshed-1.0.0-macos-arm64.tar.gz"
      sha256 "2dff6bb0fc67bbc07fb5800d3bab351cc72286e1a39a71991c4a9651fbc86b24"
    else
      odie "TokenShed currently ships prebuilt CLI archives for Apple Silicon Macs only."
    end
  end

  def install
    bin.install "tokenshed"
  end

  test do
    output = shell_output("#{bin}/tokenshed doctor")
    assert_match "TokenShed doctor", output
    assert_match "Parser-only: available", output
  end
end
