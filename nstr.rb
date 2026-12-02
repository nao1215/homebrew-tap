# typed: false
# frozen_string_literal: true

class Nstr < Formula
  desc "Nostr client for the terminal with timelines, notifications and signed notes"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.20.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/nstr-v0.20.1-x86_64-apple-darwin.tar.gz"
      sha256 "bf772642d81d991f36b88756c9ca48223f620de7843625d68cb0e8775b80b665"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/nstr-v0.20.1-aarch64-apple-darwin.tar.gz"
      sha256 "f8fc4805ab40d59650f77131c5a7ec39b4101f4af7d69f040b3a720eaa33c42c"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/nstr-v0.20.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8e454b2051906c9d0398038126be1b2092e40fc84d847bfc6f2fe64b2d095183"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/v0.20.1/nstr-v0.20.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "54e05320eb903ec26e4fd51cc4d80057ae7e9b97343a19992b13f69e6add1746"
    end
  end

  def install
    bin.install "nstr"
  end

  test do
    assert_match "nstr #{version}", shell_output("#{bin}/nstr --version")
  end
end
