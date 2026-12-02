# typed: false
# frozen_string_literal: true

class Bsky < Formula
  desc "Bluesky client for the terminal that shows pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.20.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/bsky-v0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "aa2a54a155d9718eba7b741b62914bcd92edf535c43691d09643507afe0585a1"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/bsky-v0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "33809b79354a930c6da6264565fbafe5085ce3c3369ec6dec21b19c8db01c9a5"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/bsky-v0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52ac92f54ca0cb148700eb42a0a93c1f8904f47ef12ef304e3e3b6dcc5606c04"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/bsky-v0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f273c353c020a6ff5f5fbca4ba4dfd127ae81f2c52c8c6674c4f47dd2b364316"
    end
  end

  def install
    bin.install "bsky"
  end

  test do
    assert_match "bsky #{version}", shell_output("#{bin}/bsky --version")
  end
end
