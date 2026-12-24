# typed: false
# frozen_string_literal: true

class Nstr < Formula
  desc "Nostr client for the terminal with timelines, notifications and signed notes"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.21.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/nstr-v0.21.1-x86_64-apple-darwin.tar.gz"
      sha256 "bc704564098280db165c350795a94a116117c60fb5f5170601fdf4ef4b39ac4a"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/nstr-v0.21.1-aarch64-apple-darwin.tar.gz"
      sha256 "33658777aa2b47917b94f2d86ff4a181143330e9a7651b6985d368b94ad5c6ae"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/nstr-v0.21.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e1189abfd3d8633ef45f77ba733615aeb2182f46a23627c2d783e4b4c7a466e2"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/nstr-v0.21.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2396d794db46b5f5476ee52cddd0f7ef37c7a3a8371350e9e39b8e40733a9a7"
    end
  end

  def install
    bin.install "nstr"
  end

  test do
    assert_match "nstr #{version}", shell_output("#{bin}/nstr --version")
  end
end
