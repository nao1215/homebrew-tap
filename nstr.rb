# typed: false
# frozen_string_literal: true

class Nstr < Formula
  desc "Nostr client for the terminal with timelines, notifications and signed notes"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.18.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/nstr-v0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "bfd24b2da4c7d097ee377e2136a5d04b09e2f317d52e475f72826643332b2647"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/nstr-v0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "06780cad4b22f15b967f079d73c71178c813c11b201c71410290d58f19560071"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/nstr-v0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cc159ed86035b6acb6b6b857449e285e7a96ef09b360fbfd53a1402b473bf937"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.18.0/nstr-v0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "700737173ee235e8ae27958266f60335dd6c92f210dae1a7bde95019130fdeb0"
    end
  end

  def install
    bin.install "nstr"
  end

  test do
    assert_match "nstr #{version}", shell_output("#{bin}/nstr --version")
  end
end
