# typed: false
# frozen_string_literal: true

class Mstdn < Formula
  desc "Mastodon client for the terminal with timelines, notifications and posts"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.17.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/mstdn-v0.17.1-x86_64-apple-darwin.tar.gz"
      sha256 "7fb1c42558a09ce6d0d78d8fe6f76e452fdabc152b9ed95ca261c1c66981063b"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/mstdn-v0.17.1-aarch64-apple-darwin.tar.gz"
      sha256 "bb546142f6c0104c5eb73f32f15c05ef58d6ac3d98a9b50ced8c2cf883bb7228"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/mstdn-v0.17.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28a11be2a70f98ea84d0d22b95cc2ad23d8c2b4090edccaa779805b07888844a"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/mstdn-v0.17.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d0aef6f77de966099e7ec15288dff80580da016f9512618ec9d79a6bbc6b14dc"
    end
  end

  def install
    bin.install "mstdn"
  end

  test do
    assert_match "mstdn #{version}", shell_output("#{bin}/mstdn --version")
  end
end
