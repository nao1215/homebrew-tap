# typed: false
# frozen_string_literal: true

class Nstr < Formula
  desc "Nostr client for the terminal with timelines, notifications and signed notes"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.17.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/nstr-v0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "98bca81e3a368e105c80b7b174c2228262b5b19c1ff9cf03d14b4b6058895ab6"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/nstr-v0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "0512c5a5b46772ed3798b5e054a1dfa2264bc9713a3a7c9cafb3e586517e9618"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/nstr-v0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dfec219574c5adef562341e60cc6b7474de262281c85a7fdacb2c63e8ed584dd"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/nstr-v0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aded3eda22a3a3018d4ea0b354565858546b812c15a98c4926cb2f0346f5fc50"
    end
  end

  def install
    bin.install "nstr"
  end

  test do
    assert_match "nstr #{version}", shell_output("#{bin}/nstr --version")
  end
end
