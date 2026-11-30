# typed: false
# frozen_string_literal: true

class Mstdn < Formula
  desc "Mastodon client for the terminal with timelines, notifications and posts"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.17.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/mstdn-v0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "2cfc27ba415fcb730ae629a8110d5160fe6681f3e4aa5ffa6896cd1209b53322"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/mstdn-v0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "ae01762c36b4df2f02edb777c3bc70f3390026f58013a1cb4efc989bb6ea072c"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/mstdn-v0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "104748f3c90305ddbb85b20264387087038905dc72bf7daf39065dcaf898b7cf"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.17.0/mstdn-v0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68432877db413b6cd84ead9ad8565c6bb9fbf24897ce6afab6852b219b4edde0"
    end
  end

  def install
    bin.install "mstdn"
  end

  test do
    assert_match "mstdn #{version}", shell_output("#{bin}/mstdn --version")
  end
end
