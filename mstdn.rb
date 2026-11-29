# typed: false
# frozen_string_literal: true

class Mstdn < Formula
  desc "Mastodon client for the terminal with timelines, notifications and posts"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/mstdn-v0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "e8b72095306e5e7fca11b51f10b3926ab5aa8ea9730316ef33076edaf8e8a018"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/mstdn-v0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "195bd9f6cf33773edab25c6b936ac4172f38b7f139d209258970447741537c41"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/mstdn-v0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fd023ceb7a451de5fdbe27b8bf8a4914900843e32cdeb24d08563b57b50014d9"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/mstdn-v0.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83acfeb412113faa21716425270bca5fafb0b13adc5e7a0ac6717fac19e0624e"
    end
  end

  def install
    bin.install "mstdn"
  end

  test do
    assert_match "mstdn #{version}", shell_output("#{bin}/mstdn --version")
  end
end
