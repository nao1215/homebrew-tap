# typed: false
# frozen_string_literal: true

class Bsky < Formula
  desc "Bluesky client for the terminal that shows pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.20.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/bsky-v0.20.1-x86_64-apple-darwin.tar.gz"
      sha256 "9df30d9f18fad266f730015b72b0cad6e2c1002408dbc7be73bd08fd7a7b15d7"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/bsky-v0.20.1-aarch64-apple-darwin.tar.gz"
      sha256 "ecdaaa8e9bd3bae854986ae5f8bb8729b781a6bbdae8b94498ea86584ae4434b"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/bsky-v0.20.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f1a97cd8612822ca95029bcdae183d9aef1bcdcf99b16bf8eb616b76deb0b4a"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/bsky-v0.20.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0588bbe1d33739c8a33074c2c1358467d7ce5c751f0f4e0bf2ae4a6d24df89f"
    end
  end

  def install
    bin.install "bsky"
  end

  test do
    assert_match "bsky #{version}", shell_output("#{bin}/bsky --version")
  end
end
