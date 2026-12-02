# typed: false
# frozen_string_literal: true

class Msky < Formula
  desc "Misskey client for the terminal that draws pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.21.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/msky-v0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "85822371bdafd6fc9d5896a639e2adf164b13309855c441d871250e56efdd58d"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/msky-v0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "5c757c88438566995e7cf6af375873ce8c800cd30d62648c651dda000d040fd0"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/msky-v0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d785491abeae11a7da04f42e86e0b37a4eaeaeb45121921c36cae7fbd71802c"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/msky-v0.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "678ec3b0571f2cdeb0db33bb88490bcb5ece86f7564f55919f2ccc11635f2d05"
    end
  end

  def install
    bin.install "msky"
  end

  test do
    assert_match "msky #{version}", shell_output("#{bin}/msky --version")
  end
end
