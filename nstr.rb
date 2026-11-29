# typed: false
# frozen_string_literal: true

class Nstr < Formula
  desc "Nostr client for the terminal with timelines, notifications and signed notes"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/nstr-v0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "03c5361a482115164428ce85d2ea2b2f94ad20fefb8d51e3d789132a62d5b09f"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/nstr-v0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "39f1f8a39fbc7e76db14faf1188250c567e30842a7e784b4cbf8426a653bc388"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/nstr-v0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfcd4a7a6f8876d7afb602f7430198ec2f5a61a480ca03c7c83e97f7a617727f"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/nstr-v0.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eed2a6b3e2a60abadd9c2dfe38978688f9f47da5f499facfeca54d647ac9e097"
    end
  end

  def install
    bin.install "nstr"
  end

  test do
    assert_match "nstr #{version}", shell_output("#{bin}/nstr --version")
  end
end
