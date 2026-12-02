# typed: false
# frozen_string_literal: true

class Nstr < Formula
  desc "Nostr client for the terminal with timelines, notifications and signed notes"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.21.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/nstr-v0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "7b927e5a1d2029dd2af252123bd86252562a9389bcda75bb49e166e9db38bb6f"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/nstr-v0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "6a8ca014b6cae6c05510fc00f3ecff7bcf7d2ad446dc668204839f1eeb27b84d"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/nstr-v0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78f71cbc29692b023738f40efbfe0c92120cec9a06dd2397e01db9991db2e5ed"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.21.0/nstr-v0.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d31fd2faa3ab0ca7b5010e440b7dddc3e13e519a8c476321b6a911c2a86be270"
    end
  end

  def install
    bin.install "nstr"
  end

  test do
    assert_match "nstr #{version}", shell_output("#{bin}/nstr --version")
  end
end
