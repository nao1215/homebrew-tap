# typed: false
# frozen_string_literal: true

class Bsky < Formula
  desc "Bluesky client for the terminal that shows pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/bsky-v0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "4654c5d5586f6e4a1fbd8018cc564a8de9f8069e69c164d209bed3350cb53bb6"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/bsky-v0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "a6736879337f43765da8df4d0538c7d58e78b159e0edc1d2430fdc962ddee98a"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/bsky-v0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb43b28c4fa1415b0e2e7718ce95e12c8bae93b2fb7ed9d9b06482f429630beb"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/bsky-v0.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b4cc4d28c886cf0041037212bc612d8a7bfc651858e68a042d6b5b26f7c62be3"
    end
  end

  def install
    bin.install "bsky"
  end

  test do
    assert_match "bsky #{version}", shell_output("#{bin}/bsky --version")
  end
end
