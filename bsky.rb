# typed: false
# frozen_string_literal: true

class Bsky < Formula
  desc "Bluesky client for the terminal that shows pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.17.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/bsky-v0.17.1-x86_64-apple-darwin.tar.gz"
      sha256 "cfdfc82e611b151bfd22736fbd33f62d968042b11c746edf36cb8095ab2eb0c8"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/bsky-v0.17.1-aarch64-apple-darwin.tar.gz"
      sha256 "0a40853b8d38f07ecbddb95f7c1cebd539d08753d98e376346aa15c6ee3b6edf"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/bsky-v0.17.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06f684df6c439ed0d355c3d703610239cec2cae47b527f536d6ccd38cb6bb259"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/bsky-v0.17.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b32a8487453025ab8dc784b64cb8fa56dda9091d83c70499fc7f29962175aafd"
    end
  end

  def install
    bin.install "bsky"
  end

  test do
    assert_match "bsky #{version}", shell_output("#{bin}/bsky --version")
  end
end
