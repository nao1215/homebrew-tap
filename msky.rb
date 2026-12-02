# typed: false
# frozen_string_literal: true

class Msky < Formula
  desc "Misskey client for the terminal that draws pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.20.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/msky-v0.20.1-x86_64-apple-darwin.tar.gz"
      sha256 "aea69561c6ac0c546ac0aee4eeeda6d35004beb6b904d25331d9a6f80d63a67a"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/msky-v0.20.1-aarch64-apple-darwin.tar.gz"
      sha256 "13cd1c5a975368accea9dbda90f02bf797dd4ff49bba1316ba9df9c8538f2f7b"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/msky-v0.20.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35ff0fb42b66361bb664b3aeb655520a400ae7155fa453586455e5c2cc8844f2"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/msky-v0.20.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25884817c40fb8f72ff7c48c46efaf6e20b933b098c29f3b75c9859f9486ffbd"
    end
  end

  def install
    bin.install "msky"
  end

  test do
    assert_match "msky #{version}", shell_output("#{bin}/msky --version")
  end
end
