# typed: false
# frozen_string_literal: true

class Bsky < Formula
  desc "Bluesky client for the terminal that shows pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.21.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/bsky-v0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "3dc13f51c7ca32d3b600f1a600c264d8dc4ade10729df9a769a718504a39dfad"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/bsky-v0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "7ea286e6206e048ec9ec34da807ac7e16a67ae3b47ff3ad30c48d29e5d9a6843"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/bsky-v0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf9245d321f51571a0687e07d598d9272219a40f7403c245783d916fec4d6573"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/bsky-v0.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "631bc0cff605eaf5c9bccdc60e466578394067e67f5298d062d3f32a12027f60"
    end
  end

  def install
    bin.install "bsky"
  end

  test do
    assert_match "bsky #{version}", shell_output("#{bin}/bsky --version")
  end
end
