# typed: false
# frozen_string_literal: true

class Bsky < Formula
  desc "Bluesky client for the terminal that shows pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.17.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/bsky-v0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "c61140a65e1f7ccbda3dcc534d4f4778385cd4f7a1587a7b6019ba92a03ba278"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/bsky-v0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "c5f0510d2857c4808f63f7b280fccea611f5453a7fdc35783f90b1b5ecfface2"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/bsky-v0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "708aecc171e9ff8aab44649715b354958a7764883f004ec76c27c0191c34b2b8"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/bsky-v0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42c76c56c7178cb207ebeaedbcb9b2dbf2f2d71515f466f9927cbd2da8b73a17"
    end
  end

  def install
    bin.install "bsky"
  end

  test do
    assert_match "bsky #{version}", shell_output("#{bin}/bsky --version")
  end
end
