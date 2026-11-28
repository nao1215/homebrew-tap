# typed: false
# frozen_string_literal: true

class Nstr < Formula
  desc "Nostr client for the terminal with timelines, notifications and signed notes"
  homepage "https://github.com/nao1215/social-terminal-clients"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/nstr-v0.1.0/nstr-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "9a2571e2b0fdc79beebb8abdae0c7cb6a75da5ed0ad5e946468d76edcd807b3a"
    end

    if Hardware::CPU.arm?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/nstr-v0.1.0/nstr-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "fcea69159ebbd5f44aefeaa47653836453e3af7c18e83ca8c6c5095386ecfacd"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/nstr-v0.1.0/nstr-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4e15e902178c56c2ea6a1735ab1653675b23308f804069833d40572950fe8ea"
    end

    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/nao1215/social-terminal-clients/releases/download/nstr-v0.1.0/nstr-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e7d9254809bd39cb7f9745ace6d0560d312433e59042fa04f701720aeca5edca"
    end
  end

  def install
    bin.install "nstr"
  end

  test do
    assert_match "nstr #{version}", shell_output("#{bin}/nstr --version")
  end
end
