class Tetra < Formula
  desc "App runtime and UX toolkit for pixel-based apps"
  homepage "https://solidpixels.io/products/tetra/"
  version "0.35.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/solidpixels-inc/tetra-releases/releases/download/v0.35.4/tetra_Darwin_arm64.tar.gz"
      sha256 "65c5e8ec0e77b29e2793f014c92101e07b161bed158ea3ea2fe6bd7176ab20e3"
    else
      url "https://github.com/solidpixels-inc/tetra-releases/releases/download/v0.35.4/tetra_Darwin_x86_64.tar.gz"
      sha256 "c3c0a33c38cb35c993f7de3deb9be39fc1d8f612e97b41167cba76c43f41b9fa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/solidpixels-inc/tetra-releases/releases/download/v0.35.4/tetra_Linux_arm64.tar.gz"
      sha256 "bdecc9845f78280e1e369ed1e174f59e30a2a368c624a52d65eb9aa9215f330a"
    else
      url "https://github.com/solidpixels-inc/tetra-releases/releases/download/v0.35.4/tetra_Linux_x86_64.tar.gz"
      sha256 "1c1b791ed303956a96fdb9c4e08c6949f006fbc2e62a807bef7d3a5dcd59007a"
    end
  end

  depends_on "webp"

  def install
    bin.install "tetra"
  end

  test do
    system "#{bin}/tetra", "version"
  end
end
