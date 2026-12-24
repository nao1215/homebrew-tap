# typed: false
# frozen_string_literal: true

class Msky < Formula
  desc "Misskey client for the terminal that draws pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.21.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/msky-v0.21.1-x86_64-apple-darwin.tar.gz"
      sha256 "a1931c5adf8e66a1732a73d2be60d0f582770a83fd4551aea73461d5fc3819e7"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/msky-v0.21.1-aarch64-apple-darwin.tar.gz"
      sha256 "af0e67082fa59c1218d77d3dbf2f60aed96d7ed7c60319e1aa177471145fe1b1"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/msky-v0.21.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16453007dbb91cd29fe31c8b4ca0a026b6e4d1702c306e38201766e2eedf028c"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.1/msky-v0.21.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c204bbc711ff38b6fc66a9c2fe1a53d81616f62cf619fa986bda6145ebf2ebf"
    end
  end

  def install
    bin.install "msky"
  end

  test do
    assert_match "msky #{version}", shell_output("#{bin}/msky --version")
  end
end
