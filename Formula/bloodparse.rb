# scripts/collect_release.sh fills in the version and the checksums. It goes to Formula/bloodparse.rb of the tap.
class Bloodparse < Formula
  desc "Text, tables and layout from PDF and Office files, as text, JSON or Markdown"
  homepage "https://github.com/doug-andrade/bloodparse"
  version "0.2.0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/doug-andrade/bloodparse/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "fad2ae031207f85bab88b30e64d601871a393cbc655a0d41534d967a019f4670"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/doug-andrade/bloodparse/releases/download/v0.2.0/bloodparse-darwin-arm64.tar.gz"
      sha256 "9d9656b724317243d5f39c7947d5cc74fbb918763829dd4b5638973f99efa8b7"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/doug-andrade/bloodparse/releases/download/v0.2.0/bloodparse-linux-x64.tar.gz"
      sha256 "ecc9c39824516d5cd69a78e914a09b52c83b5be78dae73290352453b92c34ff4"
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
