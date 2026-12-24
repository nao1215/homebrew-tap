# typed: false
# frozen_string_literal: true

class Bsky < Formula
  desc "Bluesky client for the terminal that shows pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.21.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/bsky-v0.21.1-x86_64-apple-darwin.tar.gz"
      sha256 "1fa86fb1c888203cc8a0138a7e02cfa4ea94c98920def300dc303c6e7bd267e6"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/bsky-v0.21.1-aarch64-apple-darwin.tar.gz"
      sha256 "cb1cce0d37c882e95ed335757245f0e53c2a5c7531db20314bf676ce3a295c31"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/bsky-v0.21.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aebf90e906fb2b32f27bf65faa564082fdc36f8aa1205eda664fa16edb1bb6f0"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/bsky-v0.21.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e38262bf18c9fa75bb0b68cb97cb2905145d7d8a9790f0549fcbd003dbd1c3cc"
    end
  end

  def install
    bin.install "bsky"
  end

  test do
    assert_match "bsky #{version}", shell_output("#{bin}/bsky --version")
  end
end
