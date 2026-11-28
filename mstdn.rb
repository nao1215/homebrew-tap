# typed: false
# frozen_string_literal: true

class Mstdn < Formula
  desc "Mastodon client for the terminal with timelines, notifications and posts"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/mstdn-v0.1.0/mstdn-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "1999fef8bddcaa2d529243eff15b2af606b7cc4195014ab9e509544a7dffa59f"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/mstdn-v0.1.0/mstdn-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "21dfa0b9dc459cef3c53946c83b302fe32a8ca298bf8fee7a6ea39aed6684282"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/mstdn-v0.1.0/mstdn-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4720f7c632d9765e4df86d9b1577e8fd8bc832742d1cc819f0f1487b3b11a907"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/mstdn-v0.1.0/mstdn-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ade745c8782fbfac6a648a1b44892e3e394a69ac43c9138a8f706496ddcdeb79"
    end
  end

  def install
    bin.install "mstdn"
  end

  test do
    assert_match "mstdn #{version}", shell_output("#{bin}/mstdn --version")
  end
end
