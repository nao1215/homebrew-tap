# typed: false
# frozen_string_literal: true

class Msky < Formula
  desc "Misskey client for the terminal that draws pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.17.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/msky-v0.17.1-x86_64-apple-darwin.tar.gz"
      sha256 "21a8b6762608f3b69a0f7532f8cbf5d4aaf81b44a2a4d46ab86b8e31ae8a0036"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/msky-v0.17.1-aarch64-apple-darwin.tar.gz"
      sha256 "7ba9749374c9c9846c39549f84893c224ba38ad5ed0c91080c7f665470acc5ef"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/msky-v0.17.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7334b807e434230fbe11f6146a0b5ae4909bae98aad682b068d16970aebb1559"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.1/msky-v0.17.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f29f06abece18d20c68507209d62fb0f8bec7fba3272fb2c12366ba9fa5838a"
    end
  end

  def install
    bin.install "msky"
  end

  test do
    assert_match "msky #{version}", shell_output("#{bin}/msky --version")
  end
end
