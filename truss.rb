# typed: false
# frozen_string_literal: true

class Truss < Formula
  desc "Rust image toolkit for CLI, HTTP, and WASM workflows"
  homepage "https://github.com/nao1215/truss"
  version "0.28.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/truss/releases/download/v0.28.1/truss-v0.28.1-x86_64-apple-darwin.tar.gz"
      sha256 "78f65c5ceeb858f68aae239e2f9566b6a757f01fcc6c2a6e1d44ca16948783f8"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/truss/releases/download/v0.28.1/truss-v0.28.1-aarch64-apple-darwin.tar.gz"
      sha256 "73d1028ebe00778be738e898d50bc2d433d92dbbdec2ea1b0fc4c41734909a12"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/truss/releases/download/v0.28.1/truss-v0.28.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6d7ba05a5c9805dc7b97b5974c28f7e69b0d38cc9991bb4c2c6dad0afbb6792"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/truss/releases/download/v0.28.1/truss-v0.28.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23d02e71ba225e966dd9f9cf9a5a981b3f615a9deb3ac3b79cad9c9c8cd85527"
    end
  end

  def install
    bin.install "truss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/truss --version")
  end
end
