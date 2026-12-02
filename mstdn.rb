# typed: false
# frozen_string_literal: true

class Mstdn < Formula
  desc "Mastodon client for the terminal with timelines, notifications and posts"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.20.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/mstdn-v0.20.1-x86_64-apple-darwin.tar.gz"
      sha256 "8b0ac78b1cac8f50e2e59c6c1cca2414a73a4a45acaf21e5f0d8cd64602fd04d"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/mstdn-v0.20.1-aarch64-apple-darwin.tar.gz"
      sha256 "0a87af80bf9cc1472ce17652bf7eb0d7996848dd9c11fac27624af2c0abfdf2e"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/mstdn-v0.20.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "747c9aa4d700282687feac0ed975987d2f5ade0ee356fe09e5c14a770dc30d40"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/mstdn-v0.20.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3bf9d2342a406b482eb301ae0efaf571a73554ffdf726e7c8f8fa8c7621626a8"
    end
  end

  def install
    bin.install "mstdn"
  end

  test do
    assert_match "mstdn #{version}", shell_output("#{bin}/mstdn --version")
  end
end
