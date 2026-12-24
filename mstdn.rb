# typed: false
# frozen_string_literal: true

class Mstdn < Formula
  desc "Mastodon client for the terminal with timelines, notifications and posts"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.21.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/mstdn-v0.21.1-x86_64-apple-darwin.tar.gz"
      sha256 "0b5ab291b31ed73d51460383bed4fa3362d30f33b9ad7b00134df0c6139f1bc4"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/mstdn-v0.21.1-aarch64-apple-darwin.tar.gz"
      sha256 "2c35772297d274afdcf229b3e4116cb0d3bbde4b0dd993b2b06c4352e6d72047"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/mstdn-v0.21.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b369f4c74fb1e3422c9abe86fdefda66886de1b04d5246989e145330c64a8e1a"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/mstdn-v0.21.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb41e37289527cb59eb112ea461178646a805ef237da7234eae672b804c1788d"
    end
  end

  def install
    bin.install "mstdn"
  end

  test do
    assert_match "mstdn #{version}", shell_output("#{bin}/mstdn --version")
  end
end
