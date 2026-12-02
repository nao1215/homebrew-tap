# typed: false
# frozen_string_literal: true

class Nstr < Formula
  desc "Nostr client for the terminal with timelines, notifications and signed notes"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.20.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/nstr-v0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "dbc3f9b82d9a1f11e81cfffda1480c31561551d1e84d24d61df137977c68c795"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/nstr-v0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "95de1cdd8a9088c6b423182724f7bc4fb8948bd5c6de1e5137716202cc33b526"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/nstr-v0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be66929e2963b1c373337b63a60357d2c933660ccebabd26704816e092dbad55"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.0/nstr-v0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31ef8427d09be7c5946347988119441bd4a184747dedcbee15c81c12b2cd99fe"
    end
  end

  def install
    bin.install "nstr"
  end

  test do
    assert_match "nstr #{version}", shell_output("#{bin}/nstr --version")
  end
end
