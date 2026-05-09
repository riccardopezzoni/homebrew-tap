class Tokenshed < Formula
  desc "Local context condenser for coding agents"
  homepage "https://github.com/riccardopezzoni/tokenshed"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/riccardopezzoni/tokenshed/releases/download/v1.0.0/tokenshed-1.0.0-macos-arm64.tar.gz"
      sha256 "fb20bd6d4b84b11e595cfc5bbe1bb0ccd36c414e9093425a9f4c9c64518aaa12"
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
