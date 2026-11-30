# typed: false
# frozen_string_literal: true

class Mstdn < Formula
  desc "Mastodon client for the terminal with timelines, notifications and posts"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.18.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/mstdn-v0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "579afcc231a169fdd8da90552e8d06e885630c5b959be1d974535b0b1e13b9c3"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/mstdn-v0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "2597650d030632cf4dbd79e6efdcd8f8452130eb06dd67d44d4b34974fb2d0ce"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/mstdn-v0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea9551ab962ea4160a2280b9b476b5811bc0ed327288afaf3772478ae0d2312a"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/mstdn-v0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5201f72cb29ef6c1526c17cf801eaf526f4250c153fe3cd671e7fdd69b817ee1"
    end
  end

  def install
    bin.install "mstdn"
  end

  test do
    assert_match "mstdn #{version}", shell_output("#{bin}/mstdn --version")
  end
end
