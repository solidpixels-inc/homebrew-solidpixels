class Tetra < Formula
  desc "App runtime and UX toolkit for pixel-based apps"
  homepage "https://solidpixels.io/products/tetra/"
  version "0.35.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/solidpixels-inc/tetra-releases/releases/download/v0.35.3/tetra_Darwin_arm64.tar.gz"
      sha256 "730b196b1c313aa1c4742d105281361621e8bfc6067ccd8e3b6b348c278f9677"
    else
      url "https://github.com/solidpixels-inc/tetra-releases/releases/download/v0.35.3/tetra_Darwin_x86_64.tar.gz"
      sha256 "6b4abbdf4e5abd1a6019e86cd5f8cc468cb37253610c626532f39e42ce5d7f07"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/solidpixels-inc/tetra-releases/releases/download/v0.35.3/tetra_Linux_arm64.tar.gz"
      sha256 "f9943a48ab2d18b69badb1cc32c448460af35bce9d5e19be97ac7a4358d5d8bc"
    else
      url "https://github.com/solidpixels-inc/tetra-releases/releases/download/v0.35.3/tetra_Linux_x86_64.tar.gz"
      sha256 "52459ad4efa5ed4e1cc7ac18cdc818c9121a25370abe13e0afe92e7ee8f9e779"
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
