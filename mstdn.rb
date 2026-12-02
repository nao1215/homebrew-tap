# typed: false
# frozen_string_literal: true

class Mstdn < Formula
  desc "Mastodon client for the terminal with timelines, notifications and posts"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.21.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/mstdn-v0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "b6ab25257e7b3ecdb35a3141518a9ec8cd0406cac013ea5adc548d353195a46d"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/mstdn-v0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "da4412ac11ef6f9f2f4681bfb37fa42091fbe200ba686eb8762ae2dc44417c55"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/mstdn-v0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c145a17eaa044bfd8d5f57ddb59967cc4ea93310e8c769008bf9a3818e5cb72c"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/mstdn-v0.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5572d192f0b0c31b71186af410cedbdc43c3782194b236c096063baebd2235d7"
    end
  end

  def install
    bin.install "mstdn"
  end

  test do
    assert_match "mstdn #{version}", shell_output("#{bin}/mstdn --version")
  end
end
