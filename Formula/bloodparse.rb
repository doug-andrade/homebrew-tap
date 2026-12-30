# scripts/collect_release.sh fills in the version and the checksums. It goes to Formula/bloodparse.rb of the tap.
class Bloodparse < Formula
  desc "Text, tables and layout from PDF and Office files, as text, JSON or Markdown"
  homepage "https://github.com/doug-andrade/bloodparse"
  version "0.1.1"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/doug-andrade/bloodparse/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c3b09642217ae827ccfab08b56c4895aebb9f58767c15c00b93c4cf3a6bb4f79"
  end

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/doug-andrade/bloodparse/releases/download/v0.1.1/bloodparse-darwin-arm64.tar.gz"
      sha256 "5015ed3fa0b0b6069f8bca60c5525a308c7507bdbd33ea362b06dd5e9bd295b0"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/doug-andrade/bloodparse/releases/download/v0.1.1/bloodparse-linux-x64.tar.gz"
      sha256 "b64fd87ad9988270b86d82344be3dd8396b21a031556aabef713d2be09268c73"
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
