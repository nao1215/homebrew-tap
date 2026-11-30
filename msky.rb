# typed: false
# frozen_string_literal: true

class Msky < Formula
  desc "Misskey client for the terminal that draws pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.18.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/msky-v0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "a507e4c3a3c3c08f45deb30336203bdf5c90fd9e5f5c1c38c54e2c13b2cb48c0"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/msky-v0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "0ea7a179bff4b86c8e412e73ebf9d676a83fe420503828206ca3a711051373d1"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/msky-v0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7142fe4b03568ddbd74599af0c61adbfa521fae52da4d193b282d597a910d4fa"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/msky-v0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae4af8ce9b56df495c201e20e0868c87572a889e64324ad83c782094704ce543"
    end
  end

  def install
    bin.install "msky"
  end

  test do
    assert_match "msky #{version}", shell_output("#{bin}/msky --version")
  end
end
