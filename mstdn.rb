# typed: false
# frozen_string_literal: true

class Mstdn < Formula
  desc "Mastodon client for the terminal with timelines, notifications and posts"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.20.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/mstdn-v0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "85bbc6a2918d0e6f3b2655960244781929a2359a8285f32806be2c2c92ee1b42"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/mstdn-v0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "b2e5395ce2a414c2bb5f5bd5e7ccae0c4bc37cffb53bb84a76a2ba81077d21cb"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/mstdn-v0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00bab955843f88b716d8ce19b3e2ebe8cf4772d7952e0445ca97deeaac68e010"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/mstdn-v0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bee4c16270a137d63d88553a64a791ff357aa625672a01c3bd3c34621c798531"
    end
  end

  def install
    bin.install "mstdn"
  end

  test do
    assert_match "mstdn #{version}", shell_output("#{bin}/mstdn --version")
  end
end
