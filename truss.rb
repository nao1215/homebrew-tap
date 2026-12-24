# typed: false
# frozen_string_literal: true

class Truss < Formula
  desc "Rust image toolkit for CLI, HTTP, and WASM workflows"
  homepage "https://github.com/nao1215/truss"
  version "0.28.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/truss/releases/download/v0.28.2/truss-v0.28.2-x86_64-apple-darwin.tar.gz"
      sha256 "b88be18f9dd9478c063ead6aded4db398d262cb85045bcca37090d6c0c2a41fd"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/truss/releases/download/v0.28.2/truss-v0.28.2-aarch64-apple-darwin.tar.gz"
      sha256 "e2bf1662f7efaa8628afe2c4e8386c199e69c4dab2614f9c125c68ac8857b232"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/truss/releases/download/v0.28.2/truss-v0.28.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "51ccf762664297abedea6d3d5e1378956a5c9d88f1dfce1c83d2ac48c8484099"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/truss/releases/download/v0.28.2/truss-v0.28.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "57cf81a40bde057c30afb4ead57aca4698e159ad26f4d953d84fdd8c656087e4"
    end
  end

  def install
    bin.install "truss"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/truss --version")
  end
end
