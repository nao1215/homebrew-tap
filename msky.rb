# typed: false
# frozen_string_literal: true

class Msky < Formula
  desc "Misskey client for the terminal that draws pictures and videos inline"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.16.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/msky-v0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "6f8545f7b427334802fbe03267255286bb1e91093de384e3c928f428bec46cd3"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/msky-v0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "62468542fc9ee736a92f45da86a5b07910e331b76d63025fbfc66a916070b4a8"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/msky-v0.16.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98af756d2b50a1100b65a0bbb8dec4ec6d498d5364cd3861592f941d23372233"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.16.0/msky-v0.16.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "54e7786c5233b0873a931819a6a8552d2ec437533e878728922f561132a726a1"
    end
  end

  def install
    bin.install "msky"
  end

  test do
    assert_match "msky #{version}", shell_output("#{bin}/msky --version")
  end
end
