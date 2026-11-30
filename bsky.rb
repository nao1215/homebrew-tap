# typed: false
# frozen_string_literal: true

class Bsky < Formula
  desc "Bluesky client for the terminal that shows pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.18.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/bsky-v0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "2da2a3524cb4feca6bcc85493765352622164ae4bea3eaf304ebdc8a1ac7121c"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/bsky-v0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "5fecfa987543b004d09ad9c695b4f1434d7dde72933f2204c70209004cbca857"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/bsky-v0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "85176efad15d6800a77b4560a13d3fed4e748998327248e0cd63c84d2c841661"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/bsky-v0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "057e0c61f949e5b34cc4f680889c8a3f907a22b88739950a771756167d98c128"
    end
  end

  def install
    bin.install "bsky"
  end

  test do
    assert_match "bsky #{version}", shell_output("#{bin}/bsky --version")
  end
end
