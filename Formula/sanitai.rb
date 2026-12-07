class Sanitai < Formula
  desc "Find secrets in your LLM chat history before someone else does"
  homepage "https://sanitai.pixelabs.net"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thepixelabs/sanitai/releases/download/v0.6.1/sanitai-0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "98a7a14dc6a4b20c489c8f7d81ab1472333339b52f62d101ab92a453643035e9"
    else
      url "https://github.com/thepixelabs/sanitai/releases/download/v0.6.1/sanitai-0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "3be09f6526874889c12c96fe6eb8c56fb41c109fc8152cc6d2d19a12d70a241c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thepixelabs/sanitai/releases/download/v0.6.1/sanitai-0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c7dc6a71f7f39951080f4359f6faf06067167396cb61353d315be9ebb66a686f"
    else
      url "https://github.com/thepixelabs/sanitai/releases/download/v0.6.1/sanitai-0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e52c0012f9e44b0b564d31442680389efef99ba4606d601e4b3a8836689c749"
    end
  end

  def install
    bin.install "sanitai"
  end

  test do
    system bin/"sanitai", "--version"
  end
end
