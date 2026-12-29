# scripts/collect_release.sh fills in the version and the checksums. It goes to Formula/bloodparse.rb of the tap.
class Bloodparse < Formula
  desc "Text, tables and layout from PDF and Office files, as text, JSON or Markdown"
  homepage "https://github.com/doug-andrade/bloodparse"
  version "0.1.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/doug-andrade/bloodparse/releases/download/v0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5323f05a847c55d7de90fd4df9fa381267c4ebf8181798d2636fff02440b6ae3"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/doug-andrade/bloodparse/releases/download/v0.1.0/bloodparse-darwin-arm64.tar.gz"
      sha256 "2b17b3b0f130035f7bbc6301a8cbef926001b723e078e7aa63b0d9510cda0c22"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/doug-andrade/bloodparse/releases/download/v0.1.0/bloodparse-linux-x64.tar.gz"
      sha256 "7780de60f988b2ef782feea019a87692622e926201f0eb7435c508972a1ef051"
    end
  end

  def install
    libexec.install Dir["*"] # the program looks for PDFium beside itself
    bin.install_symlink libexec/"bloodparse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodparse --version")
    (testpath/"page.svg").write '<svg xmlns="http://www.w3.org/2000/svg" width="99" height="99"/>'
    system bin/"bloodparse", "parse", "--no-ocr", "page.svg" # loads PDFium
  end
end
