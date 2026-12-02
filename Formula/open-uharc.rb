class OpenUharc < Formula
  desc "Native Rust compressor and extractor for UHARC archives"
  homepage "https://github.com/ghaschel/open-uharc"
  url "https://github.com/ghaschel/open-uharc/releases/download/v0.2.0/uharc-v0.2.0-macos-arm64.tar.gz"
  sha256 "c60c34de16886e426a0f40bae6361c10a34734ca759419059c1bddf95039e499"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "uharc"
    doc.install "README.md", "FORMAT.md", "THIRD-PARTY-NOTICES.md"
  end

  test do
    payload = "Homebrew UHARC round-trip\0\n" * 128
    (testpath/"input.bin").write payload
    system bin/"uharc", "a", "-m3", "--metadata=off", "smoke.uha", "input.bin"
    system bin/"uharc", "t", "smoke.uha"
    system bin/"uharc", "x", "-toutput", "smoke.uha"
    assert_equal payload, (testpath/"output/input.bin").binread
  end
end
